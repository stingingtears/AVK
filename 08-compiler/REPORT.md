# Задание 8. Компилятор, UB и санитайзеры

## Стенд и запуск

Intel Core i5-11400H (Tiger Lake, 6 ядер / 12 потоков), Windows 11.
Обычные сборки, `optbench`, UB без санитайзеров, контракты и inline asm —
`gcc`/`g++` 16.2.0 (w64devkit); ASan и UBSan — `clang` 23.1.8 (LLVM-MinGW
UCRT), потому что в w64devkit GCC нет `libasan`/`libubsan`. Valgrind, MSan
и TSan на этом хосте недоступны (п. 4–5). Python 3.11, matplotlib 3.10.9.

`make run` запускает `scripts/run.py` и `scripts/plot.py`; исходники — в
`src/`, сводки и график — в `results/`. Примеры команд:

```bash
gcc -O2 src/optbench.c -o optbench
gcc -std=c17 -O0 src/ub/case1.c -o case1
clang -std=c17 -O1 -g -fsanitize=undefined -fno-sanitize-recover=all src/ub/case1.c -o case1_ubsan
clang -O0 -g -fno-omit-frame-pointer -fsanitize=address src/asan/heap.c -o heap_asan
clang -O0 -g -fno-omit-frame-pointer -fsanitize=address \
  -fsanitize-address-use-after-return=always src/asan/uar.c -o uar_asan
ASAN_OPTIONS=detect_stack_use_after_return=1 ./uar_asan
```

## 1. Флаги и optbench

`src/optbench.c`: `N = 10^6`, статические `int32_t a[N], b[N], c[N]`,
`noinline add_arrays`, медиана 5 внутренних замеров, последний элемент
пишется в `volatile sink`, время — `clock_gettime(CLOCK_MONOTONIC)`. Скрипт
запускает каждую сборку 5 раз и снова берёт медиану (`results/optbench.csv`,
график `results/optbench.svg`).

| сборка | нс/элемент | `.text`, байт | векторы в `add_arrays` |
|---|---:|---:|---|
| `-O0` | 2.8275 | 73328 | нет |
| `-O1` | 0.8305 | 73252 | нет |
| `-O2` | 0.8956 | 73296 | нет |
| `-O3` | 0.7909 | 73504 | xmm, 8 инструкций |
| `-O3 -march=native` | 0.6578 | 73672 | ymm, 6 инструкций |

Контрольная сумма `3988275` у всех сборок одинакова. `.text` включает CRT
MinGW, поэтому разница в сотни байт — это цикл и эпилог. На `-O0` индексы
и указатели пересчитываются на стеке; `-O1`/`-O2` дают скалярный цикл
`mov (%r8,%rax,4),%r10d; add (%rdx,%rax,4),%r10d; mov %r10d,(%rcx,%rax,4)`.
На `-O3` включается авто-векторизация с проверкой перекрытия массивов:
`movdqu`/`paddd`/`movups` по 4 `int` (`xmm`). `-march=native` добавляет
AVX2 (`vmovdqu`/`vpaddd` по 8 `int`, `ymm`) и экономит ~17%. Основной
выигрыш здесь — переход от стекового `-O0` к регистровому циклу, затем
SIMD. На коротких массивах `-O3` может проиграть `-O2` из-за
версионирования, эпилога и роста кода (I-cache). `-march=native` непереносим:
на машине без нужных расширений (AVX2) бинарник упадёт на недопустимой
инструкции.

## 2. Семь случаев UB без санитайзеров и UBSan

Исходники — `src/ub/case1.c`…`case7.c`, сводка — `results/ub.csv`,
`results/ub.txt`, ассемблер — `results/asm.txt`. UBSan: `clang -std=c17
-O1/-O2 -g -fsanitize=undefined -fno-sanitize-recover=all`,
`UBSAN_OPTIONS=print_stacktrace=1`.

| # | gcc -O0 | gcc -O2 | UBSan -O1/-O2 | что видно в ассемблере |
|---|---|---|---|---|
| 1 | `1` | `1` | стр. 5:14: signed integer overflow `2147483647 + 1` | `f` свёрнута в `mov $1,%eax` уже на `-O0` |
| 2 | `-256` | `-256` | стр. 4:14: left shift of negative value `-1` | `shl $8` на обеих сборках |
| 3 | `0` | `0` | стр. 5:14: shift exponent 64 is too large | `h` — `xor %eax,%eax` даже на `-O0` |
| 4 | падение `0xC0000005` | падение `0xC0000005` | стр. 4:13: load of null pointer | на `-O2` осталось `mov (%rcx),%eax; ret`, проверка `p == NULL` удалена |
| 5 | `0` | `1` | стр. 7:13: index 10 out of bounds for `int[10]` | на `-O2` `contains` — `mov $1,%eax; ret` |
| 6 | `10 10` | `5 10` | не поймал (код 0) | на `-O2` `foo` возвращает константу `5`, запись через `short *` не влияет на `*x` |
| 7 | `0` | `0` | не поймал (код 0) | на `-O0` чтение `-4(%rbp)` (мусор, здесь 0), на `-O2` `xor %eax,%eax` |

1. `x + 1 > x` истинно для всех `int`, кроме `INT_MAX`, где сложение — UB;
   компилятор вправе вернуть `1`, и сворачивает выражение даже на `-O0`.
   UBSan ловит переполнение при `x = INT_MAX`.
2. Сдвиг отрицательного в C17 — UB; аппаратный `shl` даёт `-256`. В C++20
   сдвиг отрицательного определён по модулю $2^N$, `g++ -std=c++20 -x c++`
   тоже печатает `-256`, но уже без UB.
3. `size_t` 64-битный, сдвиг на 64 — UB; GCC свернул `h` в 0, хотя железо
   замаскировало бы счётчик.
4. На `-O0` проверка `cmpq $0`/`jne` в ассемблере есть, но load по нулю
   падает раньше; на `-O2` компилятор считает, что раз `*p` прочитан, то
   `p != NULL`, и удаляет проверку. UBSan ловит load of null pointer.
5. `i <= 10` читает `elements[10]` за границей. На `-O0` цикл остаётся и
   для `x = 42` возвращает 0; на `-O2` любой путь без `return 1` упирается
   в UB, поэтому осталось `return 1`.
6. Strict aliasing: запись `short` в память `int`. На `-O0` меняются
   младшие два байта `i`, `*x` читает 10; на `-O2` компилятор заменил `*x`
   на сохранённое 5 (`mov $5,%eax`), хотя в память записано 10. UBSan
   эффективный тип не отслеживает.
7. Неинициализированная локальная: на `-O0` читается случайный стек (здесь
   0), на `-O2` компилятор вернул 0. UBSan инициализацию не проверяет —
   нужны MSan или Valgrind.

## 3. ASan: ошибки памяти

`clang -O1 -g -fno-omit-frame-pointer -fsanitize=address prog.c` (для `heap`
— `-O0`; для `uar` — `-O0 -fsanitize-address-use-after-return=always`).
Ключевые строки — `results/asan.txt`.

| случай | сборка | главное в отчёте ASan |
|---|---|---|
| `heap.c`, `p[24]` после `malloc(16)` | `-O0` | `heap-buffer-overflow`, `WRITE of size 1`, `8 bytes after 16-byte region`, `heap.c:7:11` |
| `stack.c`, `local[argc + 100]` | `-O1` | `stack-buffer-overflow`, `READ of size 4`, `stack.c:7:13`, offset 436 в кадре `main` |
| `global.c`, `a[argc + 100]` | `-O1` | `global-buffer-overflow`, `READ of size 4`, `global.c:8:20`, `4 bytes after global variable 'a'` (400 байт) |
| `uaf.c`, чтение после `free` | `-O1` | `heap-use-after-free`, `READ of size 4`, `uaf.c:9:20`, `0 bytes inside of 4-byte region` |
| `uar.c`, адрес локальной из `bad` | `-O0` | `stack-use-after-return`, `READ of size 4`, `uar.c:10:20`, кадр `bad` (`uar.c:3`) |

`heap.c` на `-O1` не дал отчёта (код 0): запись `p[24] = 1` и выделение
нигде не наблюдаются, оптимизатор удалил их до проверок ASan. Для `uar`
одного `ASAN_OPTIONS=detect_stack_use_after_return=1` мало — нужен
compile-time флаг `always`, иначе Clang не создаёт для кадра `bad`
отдельную «фантомную» память.

Библиотека `src/lib/lib.c` (`make_list` пишет `p[n]` при массиве из `n`):

```
обычная программа + обычная библиотека: 3 (код 0)
ASan-программа + обычная библиотека:     код 0, отчёта нет
ASan-программа + ASan-библиотека:        heap-buffer-overflow, WRITE of size 4,
                                         make_list src/lib/lib.c:7:14,
                                         0 bytes after 16-byte region
```

ASan проверяет только инструментированный код: `malloc` он перехватывает,
но запись `p[4]` в библиотеке без `-fsanitize=address` никто не проверяет.
С флагом у библиотеки появляется проверка, и ошибка видна. Valgrind на
Linux поймал бы её без инструментации, перехватывая все обращения.

## 4. MSan, LSan и TSan

Исходники — `src/tools/uninit.c`, `leak.c`, `race.cpp`; вывод — `results/tools.txt`.

- **MSan.** `clang -O1 -g -fsanitize=memory src/tools/uninit.c` на
  LLVM-MinGW: `unsupported option '-fsanitize=memory' for target
  'x86_64-w64-windows-gnu'`. Обычная сборка `gcc -O0` печатает
  `uninitialized`: ветвление по `a[argc != 1]` читает неинициализированный
  `a[1]`, байты стека оказались ненулевыми. На Linux MSan должен сообщить
  `use-of-uninitialized-value` с происхождением от локального массива
  `main` (на Windows не измерено).
- **LSan.** `leak.c` выделяет 10 байт и не освобождает. На Windows
  `leak_asan` без опций завершился с кодом 0 и молча; с
  `ASAN_OPTIONS=detect_leaks=1` — `AddressSanitizer: detect_leaks is not
  supported on this platform` (код 1). На Linux LSan входит в ASan и
  сообщил бы об утечке 10 байт. В отличие от `valgrind --leak-check=full`,
  LSan не различает definitely/indirectly/possibly lost и still reachable,
  требует ASan-сборки, зато работает без пересборки всего окружения и
  быстрее; Valgrind работает на любом бинарнике, но медленный.
- **TSan.** `clang++ -O1 -g -fsanitize=thread -pthread src/tools/race.cpp`
  на Windows: `unsupported option '-fsanitize=thread'`. Обычная сборка
  `g++ -O2 -pthread` печатает `stop=1`. В программе гонка: producer пишет
  `flag = true`, consumer крутит `while (!flag) {}` и затем пишет
  `stop = true`. `volatile` не даёт атомарности и синхронизации: нет
  happens-before, доступ к `flag` из двух потоков — data race (UB). На
  Linux TSan показал бы запись в producer, чтение в consumer и глобальную
  `flag`; исправление — `std::atomic<bool>` с acquire/release или mutex.

## 5. Valgrind и цена инструментов

Valgrind на Windows-хосте нет, его вывод не измерялся. Обычные сборки для
него собраны (`gcc -O0/-O1 -g`, `g++ -O1 -g -pthread`), их поведение без
санитайзеров записано в `results/tools.txt` (heap падает с `0xC0000374` —
повреждение кучи, stack/global/uaf печатают мусор, uar падает с
`0xC0000005`). Команды для Linux:

```bash
gcc -O0 -g src/asan/heap.c -o heap;      gcc -O0 -g src/tools/leak.c -o leak
gcc -O0 -g src/tools/uninit.c -o uninit; g++ -O1 -g -pthread src/tools/race.cpp -o race
gcc -O1 -g src/asan/stack.c -o stack;    gcc -O1 -g src/asan/global.c -o global
valgrind --leak-check=full ./heap; valgrind --leak-check=full ./leak
valgrind ./uninit; valgrind --tool=helgrind ./race
valgrind ./stack;  valgrind ./global
gcc -shared -fPIC -g src/lib/lib.c -o libfoo.so
gcc -g src/lib/main.c -L. -lfoo -Wl,-rpath,$PWD -o main
valgrind --leak-check=full ./main
```

1. **Memcheck против ASan.** Memcheck ловит неинициализированную память
   (`uninit`), утечки (`leak`) и ошибки в неинструментированной библиотеке;
   ASan ловит выходы за границы stack/global, `stack-use-after-return`,
   работает быстрее, но не ловит uninit и требует пересборки. Оба ловят
   heap overflow/use-after-free/double free.
2. **Почему Memcheck не видит границы stack/global.** Он не знает границ
   объектов: соседние байты стека и секции данных для него адресуемы; он
   отслеживает только `malloc`-блоки и неинициализированность. Компилятор
   знает размеры и время жизни локальных/глобальных объектов, поэтому ASan
   расставляет вокруг них красные зоны и проверяет каждое обращение.
3. **Valgrind на ASan-бинарнике.** Так запускать нельзя: ASan резервирует
   теневую память и подменяет аллокатор, Valgrind эмулирует процессор со
   своей теневой схемой; они конфликтуют (ASan не может зарезервировать
   shadow memory под Valgrind). На хосте без Valgrind опыт не выполнялся.
4. **Библиотека без ASan.** Ошибка в `lib.c` остаётся незамеченной, потому
   что ASan-проверки вставляются при компиляции; в обычной библиотеке
   запись в красную зону — обычный `mov`, которого ASan не видит (код 0).
   Valgrind инструментирует машинный код целиком и на Linux поймал бы
   такую запись в обычной библиотеке.

Цена инструментов (`src/slow.c`: сумма массива из $10^8$ `uint8_t`, 5
запусков, внутри каждого медиана 5 циклов; `-O2 -g`; `results/slow.csv`):

| сборка | время, с | к clang-normal | к gcc-normal |
|---|---:|---:|---:|
| gcc normal | 0.0240 | 0.91 | 1.00 |
| clang normal | 0.0265 | 1.00 | 1.10 |
| clang + ASan | 0.0685 | 2.58 | 2.85 |
| clang + UBSan | 0.0265 | 1.00 | 1.10 |

ASan замедляет этот цикл в ~2.6 раза; UBSan здесь практически бесплатен
(проверки индексов и арифметики оптимизировались/стоят мало, на другом
коде вклад может быть заметнее). MSan/TSan/Valgrind не измерялись.

## Сравнение инструментов

| инструмент | что проверено и поймано | что пропущено / ограничения | замедление |
|---|---|---|---|
| ASan (clang 23) | 5/5 ASan-примеров (`heap`, `stack`, `global`, `uaf`, `uar`), ошибка в ASan-библиотеке; на `-O1` `heap.c` промолчал | не ловит uninit, strict aliasing, арифметический UB; нужна инструментация библиотек; `uar` — Clang + отдельный флаг | 2.58× к clang-normal |
| UBSan (clang 23) | случаи 1–5 (overflow, сдвиги, NULL, граница массива); `align.c` и `unreachable.c` | не поймал случаи 6 (strict aliasing) и 7 (uninit); память не проверяет | 1.00× здесь |
| MSan | не запускался: `-fsanitize=memory` не поддерживается целью Windows | ловит только неинициализированные чтения при полной инструментации | — |
| LSan | входит в ASan; на Windows `detect_leaks` не поддерживается | только утечки; требует ASan-сборки | входит в ASan |
| TSan | не запускался: `-fsanitize=thread` не поддерживается целью Windows | только гонки; несовместим с ASan в одной сборке | — |
| Valgrind Memcheck | не запускался: нет на Windows | ловит uninit/утечки/heap и библиотеки без пересборки; не видит границы stack/global; конфликтует с ASan | не измерено |

## 6. Алиасинг и restrict

`src/alias.c`: `add3`/`copy2` и версии с `restrict`; `results/alias.txt`,
фрагменты ассемблера — `results/asm.txt`. Сборка:
`gcc -O2/-O3 [-fno-strict-aliasing] -fopt-info-vec-all src/alias.c -c`,
перекрытие: `gcc -O2/-O3 -DOVERLAP_MAIN src/alias.c -o alias_overlap`.

На `-O2` `add3` не векторизуется (`couldn't vectorize loop`): компилятор не
знает, что `dst` не перекрывается с `a` или `b`. `add3_restrict` уже на
`-O2` собран вектором без проверок (`movdqu`/`paddd`/`movups`). На `-O3`
`add3` получает versioned loop: перед вектором проверка перекрытия
диапазонов, при пересечении — скалярный цикл:

```asm
add3:
    lea    -0x4(%rcx),%rax
    mov    %rax,%r10
    sub    %rdx,%r10
    cmp    $0x8,%r10
    jbe    scalar          ; возможное перекрытие -> скалярный цикл
    ...
    movdqu (%rdx,%rax,1),%xmm0
    paddd  (%r8,%rax,1),%xmm0
    movups %xmm0,(%rcx,%rax,1)
```

В `fopt-info` это `loop versioned for vectorization because of possible
aliasing`. `-fno-strict-aliasing` ничего не меняет: речь о перекрытии
указателей одного типа `int *`, а не о type-based aliasing. `restrict` —
обещание, что объект в течение блока доступен только через этот указатель;
оно снимает проверку и разрешает векторизацию, но ложное обещание — UB.

Перекрытие (`copy2(a + 1, a, 11)`, умножение на 2):

```
copy2 без restrict, -O2 и -O3:  1 2 4 8 16 32 64 128 256 512 1024 2048
copy2_restrict, -O2:            1 2 4 6 8 10 12 14 16 18 36 72
copy2_restrict, -O3:            1 2 4 6 8 10 12 14 16 32 20 22
```

Обычная версия на `-O3` проверяет перекрытие и уходит в скалярный цикл,
давая последовательное удвоение; `restrict` отключает проверку, и
результат зависит от оптимизации — оба варианта с `restrict` неверны.
Правильного ответа у UB нет: совпадение с ожидаемым — случайность.

## 7. Контракты

`src/contracts/half.cpp`, `align.c`, `unreachable.c`; вывод и ассемблер —
`results/contracts.txt`, `results/asm.txt`.

**`[[assume(x >= 0)]]`** (`g++ -std=c++23 -O2`): `half_assume` —
`mov %ecx,%eax; sar $1,%eax; ret`, а `half_plain` обязан исправить
отрицательные (`shr $31; add; sar`). Запуск с `x = -1`: `assume=-1 plain=0`.
Обещание неотрицательности позволило заменить деление сдвигом; нарушение —
UB, результат `half_assume(-1) = -1` не гарантирован.

**`__builtin_assume_aligned(p, 32)`** в `noinline load_aligned`. Обычный
запуск на x86 с `buf + 1` (адрес выровнен на 1) не падает, но печатает
мусор `1852334684`. Clang UBSan (`-O2 -g -fsanitize=undefined
-fno-sanitize-recover=all`) сообщает `assumption of 32 byte alignment for
pointer of type 'const int *' failed`, `address is 1 aligned, misalignment
offset is 1 bytes`, код 1. Обещание выравнивания — не проверка: на строгой
архитектуре или при векторной загрузке ошибка даст исключение/мусор.

**`__builtin_unreachable()`** в `default` `switch`. `classify_ub` на `-O2`:

```asm
lea 0x5(%rcx,%rcx,4),%eax
add %eax,%eax
ret
```

То есть `10 * x + 10` без проверки диапазона: при `x = 5` получается 60.
`classify_safe` с `default: return -1` содержит `cmp $0x3,%ecx;
cmovae %edx,%eax`. UBSan ловит `execution reached an unreachable program
point` (стр. 8:14), код 1. `assert` — runtime-проверка (пока не `NDEBUG`),
она завершает программу при ложном условии; `[[assume]]`,
`__builtin_assume_aligned` и `__builtin_unreachable` — контракты без
проверки, ложь в них сразу делает поведение неопределённым и позволяет
компилятору удалять код.

## 8. Inline asm

Исходники — `src/asm/add.c`, `rdtsc.c`, `vol.c`; вывод и ассемблер —
`results/asm_bench.txt`, `results/asm.txt`.

**Сложение.** Пять пар, включая отрицательные, совпали (`код 0`).
`add_normal` — `lea (%rcx,%rdx,1),%rax; ret`; `add_asm` —
`mov %rcx,%rax; add %rdx,%rax; ret`. На x86 `add` двухоперандная
(`dest += src`), поэтому нужен `mov`; на RISC-V трёхоперандная `add rd,
rs1, rs2` обошлась бы без него. Обычное сложение компилятор может свернуть
в константу, заменить на `lea`, встроить и векторизовать; asm-блок с
`"+r"` и `"r"` он обязан сохранить как написанный.

**rdtsc.** `rdtsc.c` калибрует TSC по `clock_gettime` (`tsc_hz=2.688 GHz`),
сравнивает `asm` с `__rdtsc()`: разница ~30–40 тиков. На $10^7$ итераций:
пустой цикл с `asm volatile("" ::: "memory")` — 0.563 тика (0.210 нс) на
итерацию, зависимая цепочка `p = p->next` по 1024 узлам — 5.654 тика
(2.103 нс). TSC тикает с постоянной частотой и измеряет время, а не такты
ядра (частота ядра отличается из-за boost/C-states); `rdinstret` считает
вышедшие инструкции, а не такты. `rdtsc` не сериализует исполнение: без
`lfence`/`rdtscp` чтения могут переставиться или обогнать окружающий код,
поэтому используются `lfence; rdtsc` и `rdtscp; lfence`.

**volatile и `"memory"`.** В `vol.c` три функции читают TSC дважды. GCC 16
на `-O2` оставляет два `rdtsc` во всех трёх (`plain`, `volatile`, `memory`
~30–34 тика). Clang 23 на `-O2` для `delta_plain` даёт `xor %eax,%eax;
ret` (`plain=0`), а `delta_volatile` и `delta_memory` сохраняют оба `rdtsc`
(32–34 тика). Стандарт разрешает свернуть два одинаковых non-volatile asm
с одинаковыми входами: компилятор не знает, что `rdtsc` читает меняющееся
состояние; GCC 16 просто не пользуется этим правом. `volatile` запрещает
удаление, CSE и перестановку asm-блоков между собой; `"memory"` clobber
сообщает, что asm может читать/писать произвольную память, и запрещает
переносить через него загрузки/записи и кэшировать значения в регистрах.
Ни то, ни другое не заменяет аппаратный барьер (`lfence`/`rdtscp`).

Отдельного скалярного интринсика сложения `long` в x86 нет; сравнение с
интринсиком показано для `__rdtsc()`: компилятор знает его семантику и
может оптимизировать, тогда как asm (особенно `volatile`) — чёрный ящик.

## Ответы на вопросы

1. Для представимого `int` без переполнения `x + 1 > x` всегда истинно;
   при `x = INT_MAX` сложение — UB (C17 6.5/5), поэтому компилятор вправе
   заменить выражение на `1` — это разрешено стандартом C и C++.
2. `restrict` сообщает, что доступ к объекту идёт только через данный
   указатель, и снимает проверки перекрытия — можно векторизовать цикл и
   переставлять загрузки/записи (`add3` с versioned loop против прямого
   вектора у `restrict`). Опасен при перекрывающихся буферах от caller:
   это UB, и результат `copy2_restrict` меняется с оптимизацией.
3. `-ffast-math` разрешает переассоциацию, приближения, игнорирует NaN/Inf
   и знак нуля; порядок сложения меняет результат, обработка исключений
   ломается. В деньгах/физике это недопустимо: деньги лучше считать в
   целых/фиксированной точке, а в физике явно контролировать точность.
4. Inline asm нужен для инструкций и барьеров, которых нет в C (`rdtsc`,
   `rdtscp`, `cpuid`, `lfence`/`mfence`, системные последовательности) и
   точной последовательности инструкций. Он вредит в обычном коде:
   блокирует оптимизации, непереносим, а неверные ограничения/clobber'ы
   приводят к трудноуловимым ошибкам.
5. ASan отслеживает адресуемость и время жизни (красные зоны, теневые
   байты), но не инициализированность: чтение выделенного, но не
   заполненного байта адресуемо. MSan отслеживает, какие биты записаны, и
   сообщает `use-of-uninitialized-value`; Valgrind Memcheck делает это
   через V-биты и ловит ветвление или syscall по неинициализированным данным.
6. Memcheck не знает границ стековых и глобальных объектов: соседние
   байты для него адресуемы, он отслеживает только `malloc`-блоки и
   неинициализированность. Компилятор знает размеры и время жизни
   объектов, поэтому ASan окружает их красными зонами и проверяет каждое
   обращение.
7. Оптимизатор может удалить запись и выделение, если результат нигде не
   наблюдается; ASan-проверки вставляются после таких оптимизаций, и
   проверять нечего (`heap.c` на `-O1` — код 0). Санитайзер и оптимизатор
   не независимы: доступ должен дожить до ASan (`-O0`, `volatile`,
   использование результата).
8. ASan, MSan и TSan — разные проходы инструментации с несовместимыми
   схемами теневой памяти и перехватчиками; их нельзя включать в одну
   сборку. MSan вдобавок требует инструментировать весь код, включая
   библиотеки; поэтому инструменты запускают по отдельности.
9. `assert(expr)` — runtime-проверка (пока не `NDEBUG`): при ложном условии
   программа завершается. `__builtin_expect` — только подсказка о
   вероятности ветки, семантика не меняется. `[[assume(expr)]]` — обещание
   без проверки, ложь — UB: `half_assume(-1)` даёт `-1` вместо `0`, а
   `__builtin_unreachable` при `x = 5` вернул 60 вместо `-1`.
10. Valgrind удобнее для готового бинарника или чужой библиотеки без
    пересборки, смешанного кода, утечек с классификацией или
    неинициализированной памяти, а также когда нужен один инструмент для
    разных проверок (Memcheck, Helgrind, Massif, Callgrind). Плата —
    большое замедление (обычно в разы-десятки раз) и отсутствие поддержки
    на Windows; в работе он не запускался, команды для Linux даны в п. 5.

## Ограничения

На Windows-хосте нет Valgrind, а LLVM-MinGW Clang не поддерживает MSan,
TSan и LSan (`detect_leaks`) для цели `x86_64-w64-windows-gnu`; их
результаты не выдаются за измеренные — указаны команды и ожидаемые
диагнозы для Linux. `perf` не использовался. Числа получены на одной
машине; тайминги `optbench` и `slow` — медианы пяти запусков и зависят от
фоновой нагрузки.
