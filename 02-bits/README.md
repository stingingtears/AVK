# Задание 2. Биты без ветвлений

Девять функций без `if`/циклов/`?:`/`&&`/`||`/`__builtin_*`, две ветвящиеся
версии для сравнения, листинги для x86-64, x86-64-v3, rv64gc и rv64gc_zbb,
замер `popcount32` на 4 млн элементов. Полный текст с объяснениями и таблицами —
в [REPORT.md](REPORT.md).

Машина: Intel Core i5-11400H, 6 ядер / 12 потоков, 2.70 ГГц, Windows 11.
Компилятор: GCC 16.2.0 (MinGW-w64 w64devkit локально и Godbolt для листингов
RISC-V), для пары сравнений — Clang 22.1.0.

## Что лежит в папке

```
02-bits/
├── funcs.h                 девять функций и две ветвящиеся версии
├── bits.c                  проверки и --bench (шаблон из задания)
├── REPORT.md               отчёт по всем частям A–D
├── asm/
│   ├── bits_funcs.c        только funcs.h, без main — исходник для Godbolt
│   ├── c1c2.c              функции частей C1 и C2
│   ├── builtins.c          __builtin_* для сравнения (не решение)
│   ├── fetch_godbolt.py    запрос листинга через Godbolt API
│   ├── bits_x86-64_gcc16.2.s
│   ├── bits_x86-64-v3_gcc16.2.s
│   ├── bits_rv64gc_gcc16.2.s
│   ├── bits_rv64gc_zbb_gcc16.2.s
│   ├── bits_x86-64_clang22.1.s, bits_rv64gc_clang22.1.s
│   ├── c1c2_*_gcc16.2.s, c1c2_x86-64_clang22.1.s
│   ├── builtins_*_gcc16.2.s
│   └── bits_bench_x86-64*_O2_gcc16.2.s   листинги цикла замера
├── results/
│   ├── bits.csv            105 строк: 3 сборки × 7 запусков × 5 прогонов
│   ├── raw_*.txt           вывод --bench как есть
│   ├── bench-summary.txt   медианы
│   ├── bits-bench.png      график нс/элемент
│   └── asm-counts.csv      число инструкций и ветвлений по всем листингам
└── scripts/
    ├── analyze_asm.py      счёт инструкций и поиск переходов в .s
    ├── bench_to_csv.py     raw_*.txt -> bits.csv и сводка
    └── plot_bench.py       график по bits.csv
```

## Сборка и запуск

Проще всего из каталога `02-bits` (в PowerShell; `gcc` должен быть в `PATH`):

```powershell
gcc -std=c17 -O2 -Wall -Wextra -Wpedantic -o bits.exe bits.c
gcc -std=c17 -O2 -Wall -Wextra -Wpedantic -march=x86-64-v3 -o bits-v3.exe bits.c
./bits.exe          # OK
./bits.exe --bench  # 5 прогонов, медиана, минимум, максимум
./bits-v3.exe --bench
```

Дополнительно я собирал `-fno-tree-vectorize` (скалярный SWAR) и санитайзер.
В MinGW нет `libubsan`, поэтому вместо обычного `-fsanitize=undefined`
использовал режим с `ud2` вместо вызова библиотеки:

```powershell
gcc -std=c17 -O2 -Wall -Wextra -Wpedantic -fno-tree-vectorize -o bits-scalar.exe bits.c
gcc -std=c17 -O2 -Wall -Wextra -Wpedantic `
    -fsanitize=undefined -fsanitize-undefined-trap-on-error -o bits-ubsan.exe bits.c
./bits-ubsan.exe   # OK
```

Если `gcc` нет в PATH, в моём случае помогало добавить каталог w64devkit:
`$env:Path = "C:\...\w64devkit\bin;$env:Path"`.

## Как получены результаты

Листинги для таблицы инструкций сняты на Godbolt компиляторами
`x86-64 gcc 16.2` и `RISC-V (64-bits) gcc 16.2.0` с `-std=c17 -O2` (для x86
ещё `-masm=intel`). В `bits.c` есть `main`, поэтому для Godbolt сделан
отдельный маленький файл `asm/bits_funcs.c`, который просто включает
`funcs.h`. Запросы повторяются так (из каталога `02-bits/asm`):

```powershell
python fetch_godbolt.py cg162 bits_funcs.c bits_x86-64_gcc16.2.s "-std=c17 -O2 -masm=intel" intel
python fetch_godbolt.py cg162 bits_funcs.c bits_x86-64-v3_gcc16.2.s "-std=c17 -O2 -march=x86-64-v3 -masm=intel" intel
python fetch_godbolt.py rv64-cgcc1620 bits_funcs.c bits_rv64gc_gcc16.2.s "-std=c17 -O2 -march=rv64gc" att
python fetch_godbolt.py rv64-cgcc1620 bits_funcs.c bits_rv64gc_zbb_gcc16.2.s "-std=c17 -O2 -march=rv64gc_zbb" att
```

Числа инструкций (включая `ret`) и наличие переходов считает
`scripts/analyze_asm.py`:

```powershell
python scripts/analyze_asm.py
```

Замер: `bits.exe --bench` и `bits-v3.exe --bench` запускал по 7 раз (сначала 3,
потом ещё 4 — на ноутбуке были скачки), внутри каждого запуска свои 5 прогонов.
Скрипты `scripts/bench_to_csv.py` и `scripts/plot_bench.py` собирают
`results/bits.csv`, `results/bench-summary.txt` и картинку.

## Коротко о результатах

| Сборка | Медиана, с | нс/элемент | Ускорение |
|---|---:|---:|---:|
| `-O2` | 0.004989 | 1.19 | 1.00× |
| `-O2 -march=x86-64-v3` | 0.004360 | 1.04 | 1.14× |
| `-O2 -fno-tree-vectorize` (доп.) | 0.011841 | 2.82 | 0.42× |

Это медиана медиан 7 запусков; сырые времена и медианы по отдельным запускам —
в `results/`. Выигрыш от `popcnt` на `-O2` получился скромным, потому что
GCC 16 сам векторизует SWAR-версию через SSE2 (подробности и листинги цикла —
в отчёте). Без авто-векторизации `popcnt` быстрее скалярного SWAR в 2.72×.

Инструкции и ветвления (GCC 16.2, `-O2`, вместе с `ret`):

| функция | x86-64 | x86-64-v3 | rv64gc | rv64gc_zbb |
|---|---:|---:|---:|---:|
| `bswap32` | 3 | 3 | 13 | 3 |
| `is_pow2` | 8 | 7 | 6 | 6 |
| `parity32` | 14 | 14 | 12 | 12 |
| `popcount32` | 16 | 3 | 22 | 2 |
| `ctz32` | 6 | 4 | 10 | 3 |
| `clz32` | 30 | 28 | 23 | 23 |
| `next_pow2` | 22 | 22 | 16 | 16 |
| `sign_extend` | 6 | 5 | 5 | 5 |
| `sat_add32` | 10 | 10 | 10 (`ble`, `bge`) | 7 |

Все девять функций проходят проверки (`OK`) при `-O2`, `-march=x86-64-v3` и с
UBSan; переходы в машинном коде есть только у `sat_add32` на `rv64gc` — GCC
сам собрал безветвевой `clamp` через `ble`/`bge`. На x86 там `cmov`, на
`rv64gc_zbb` — `min`/`max`.
