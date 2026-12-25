# AVK

Решения заданий курса
[«Архитектура вычислительных комплексов»](https://savaleriy.github.io/tusur-engineers-csa/).

| задание | тема | код |
|---|---|---|
| [01-python-godbolt](01-python-godbolt/) | Python, C и Godbolt: умножение матриц, порядки циклов, Штрассен | Python, C |
| [02-bits](02-bits/) | биты без ветвлений, ассемблер x86-64 и RISC-V | C |
| [03-assembly](03-assembly/) | чтение ассемблера x86-64 и RISC-V | C |
| [04-floating-point](04-floating-point/) | плавающая точка, точность, субнормальные, FMA | C |
| [05-profiling](05-profiling/) | профилирование и оптимизация `heat` | C |
| [06-pipeline-ilp](06-pipeline-ilp/) | конвейер, латентность и ILP | C |
| [07-branches](07-branches/) | ветвления, branchless и раскладка кода | C |
| [08-compiler](08-compiler/) | компилятор, UB, санитайзеры и inline asm | C, C++ |
| [09-memory](09-memory/) | латентность и пропускная способность памяти | C |

## Устройство

Одна папка на задание. Внутри — исходники, листинги, скрипты, сырые
результаты замеров и отчёт `README.md` или `REPORT.md` с ответами.

```
01-python-godbolt/
├── part1/              сведения о машине
├── python/             замеры Python, порядки циклов
├── c/                  те же порядки на C, -O0 и -O3
├── strassen/           Штрассен, порог переключения
├── asm/                листинги с Godbolt, скрипт запроса
└── README.md           отчёт

02-bits/
├── funcs.h             девять функций и две ветвящиеся версии
├── bits.c              проверки и --bench из шаблона задания
├── asm/                исходники для C1/C2 и листинги x86-64 и RISC-V
├── results/            времена, медианы, график, подсчёт инструкций
├── scripts/            анализ листингов, сводка и график
├── README.md           краткое описание и запуск
└── REPORT.md           отчёт по частям A–D

03-assembly/
├── src/                mul_ijk/mul_ikj, Штрассен, max2/max3/sum/f
├── asm/                листинги x86-64 и RISC-V, скрипт запроса
└── REPORT.md           разбор внутренних циклов, рекурсии и кадров

04-floating-point/
├── src/                print_float, суммы, субнормальные, FMA, fp_examples
├── asm/                листинги x86-64, x87 и RISC-V
├── results/            вывод программ и замеры субнормальных
└── REPORT.md           отчёт по пунктам 1–5

05-profiling/
├── src/                heat.c и check.py
├── expected/           контрольные выводы 512×100 и 2048×200
├── steps/              версии v0–v7 и отброшенные пробы
├── scripts/            замеры и график распределения
├── results/            CSV, SVG, проверки и листинги
└── REPORT.md           отчёт по оптимизации

06-pipeline-ilp/
├── src/                asm_bench.c и ilp.c
├── scripts/            run.py
├── results/            asm_bench.csv и ilp.csv
└── REPORT.md           отчёт по частям A и B

07-branches/
├── src/                part_a.c … part_e.c
├── scripts/            замеры, PGO, ассемблер и три SVG-графика
├── results/            CSV, SVG и asm.txt
└── REPORT.md           отчёт по частям A–F

08-compiler/
├── src/                optbench, UB, ASan, MSan/LSan/TSan, контракты, asm
├── scripts/            прогон замеров и график optbench
├── results/            CSV, TXT, SVG и ключевые строки санитайзеров
├── Makefile            make run
└── REPORT.md           отчёт по пунктам 1–8 и ответы на вопросы

09-memory/
├── src/                memlat.c, bandwidth.c
├── scripts/            замеры и два SVG-графика
├── results/            CSV и SVG
├── Makefile            make run
└── REPORT.md           стенд, паспорт, закон Литтла и ответы
```

Сборки и кэш Python в репозиторий не входят (`.gitignore`).

## Машина и инструменты

Замеры из заданий 1 и 2 сделаны на Intel Core i5-11400H (6 ядер / 12 потоков,
2.70 ГГц), Windows 11. Локально использовались Python 3 и MinGW-w64 GCC 16.2.0
из w64devkit; листинги для RISC-V и сравнения компиляторов снимались на
Godbolt (GCC 16.2.0 и Clang 22.1.0). В задании 8 санитайзеры собирались
LLVM-MinGW Clang 23.1.8 (в w64devkit GCC нет их runtime), Valgrind, MSan и
TSan на Windows-хосте недоступны. Задание 9 снято там же: `lscpu` и `perf`
на Windows нет, спецификация памяти взята из `Win32_Processor` /
`Win32_PhysicalMemory` и Intel ARK. Команды сборки и запуска — в README
соответствующих заданий.
