"""Подсчёт инструкций и поиск ветвлений в листингах из asm/.

Запуск из каталога 02-bits:
    python scripts/analyze_asm.py
Пишет results/asm-counts.csv и печатает сводку.
"""
import csv
import os
import re

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

FUNCS9 = [
    "bswap32", "is_pow2", "parity32", "popcount32", "ctz32", "clz32",
    "next_pow2", "sign_extend", "sat_add32",
]

FILES = [
    ("x86-64 gcc 16.2", "asm/bits_x86-64_gcc16.2.s"),
    ("x86-64-v3 gcc 16.2", "asm/bits_x86-64-v3_gcc16.2.s"),
    ("rv64gc gcc 16.2", "asm/bits_rv64gc_gcc16.2.s"),
    ("rv64gc_zbb gcc 16.2", "asm/bits_rv64gc_zbb_gcc16.2.s"),
    ("x86-64 clang 22.1", "asm/bits_x86-64_clang22.1.s"),
    ("rv64gc clang 22.1", "asm/bits_rv64gc_clang22.1.s"),
    ("c1c2 x86-64 gcc 16.2", "asm/c1c2_x86-64_gcc16.2.s"),
    ("c1c2 rv64gc gcc 16.2", "asm/c1c2_rv64gc_gcc16.2.s"),
    ("c1c2 x86-64 clang 22.1", "asm/c1c2_x86-64_clang22.1.s"),
    ("builtins x86-64 gcc 16.2", "asm/builtins_x86-64_gcc16.2.s"),
    ("builtins x86-64-v3 gcc 16.2", "asm/builtins_x86-64-v3_gcc16.2.s"),
    ("builtins rv64gc gcc 16.2", "asm/builtins_rv64gc_gcc16.2.s"),
    ("builtins rv64gc_zbb gcc 16.2", "asm/builtins_rv64gc_zbb_gcc16.2.s"),
]

LABEL_RE = re.compile(r'^(?:"([^"]+)"|([A-Za-z_][\w.$]*)):\s*$')
X86_PREFIXES = {"rep", "repe", "repz", "repne", "repnz", "lock", "notrack", "bnd", "data16"}
RISCV_BRANCH_RE = re.compile(
    r'^(c\.)?(b(eq|ne|lt|ge|ltu|geu|eqz|nez|lez|gtz|ltz|gez|gt|le|gtu|leu)'
    r'|j|jal|jalr|jr|tail|call)$')


def is_branch(arch, mnemonic, operands):
    if arch == "x86":
        if mnemonic in ("ret", "retq"):
            return False
        if mnemonic.startswith("j"):
            return True
        if mnemonic in ("call", "callq", "loop", "loope", "loopne"):
            return True
        return False
    # RISC-V
    if mnemonic == "ret":
        return False
    if mnemonic in ("jr", "jalr") and operands.replace(" ", "").startswith("ra"):
        return False  # псевдоним ret
    return bool(RISCV_BRANCH_RE.match(mnemonic))


def parse(path, arch):
    """Вернуть dict имя -> {'insns': [...], 'branches': [мнемоники]}."""
    with open(path, encoding="utf-8") as f:
        lines = f.read().splitlines()
    funcs = {}
    current = None
    for raw in lines:
        line = raw.split("#", 1)[0].rstrip()
        if not line:
            continue
        m = LABEL_RE.match(line)
        if m:
            name = m.group(1) or m.group(2)
            if name.startswith("."):
                continue  # локальная метка .L..
            current = name
            funcs.setdefault(current, {"insns": [], "branches": []})
            continue
        if not raw[:1].isspace():
            continue
        s = line.strip()
        if not s or s.startswith(".") or s.startswith(";"):
            continue
        parts = s.split(None, 2)
        mnemonic = parts[0]
        operands = parts[2] if len(parts) > 2 else ""
        if mnemonic in X86_PREFIXES and arch == "x86":
            if len(parts) > 1:
                mnemonic = parts[1]
                operands = parts[2] if len(parts) > 2 else ""
        if current is None:
            continue
        funcs[current]["insns"].append(mnemonic)
        if is_branch(arch, mnemonic, operands):
            funcs[current]["branches"].append(mnemonic)
    return funcs


def main():
    arch_of = lambda label: "riscv" if "rv" in label else "x86"
    all_rows = []
    parsed = {}
    for label, rel in FILES:
        path = os.path.join(ROOT, rel)
        if not os.path.exists(path):
            print("нет файла:", rel)
            continue
        funcs = parse(path, arch_of(label))
        parsed[label] = funcs
        for name, info in funcs.items():
            all_rows.append({
                "target": label,
                "file": rel,
                "function": name,
                "instructions": len(info["insns"]),
                "branches": len(info["branches"]),
                "branch_mnemonics": " ".join(info["branches"]),
            })

    out_csv = os.path.join(ROOT, "results", "asm-counts.csv")
    os.makedirs(os.path.dirname(out_csv), exist_ok=True)
    with open(out_csv, "w", encoding="utf-8", newline="") as f:
        w = csv.DictWriter(f, fieldnames=["target", "file", "function",
                                          "instructions", "branches",
                                          "branch_mnemonics"])
        w.writeheader()
        w.writerows(all_rows)
    print("записано:", out_csv)

    targets4 = ["x86-64 gcc 16.2", "x86-64-v3 gcc 16.2",
                "rv64gc gcc 16.2", "rv64gc_zbb gcc 16.2"]
    print("\nИнструкции (включая ret), GCC 16.2:")
    header = f"{'функция':<14}" + "".join(f"{t:>22}" for t in targets4)
    print(header)
    for fn in FUNCS9:
        row = f"{fn:<14}"
        for t in targets4:
            info = parsed[t].get(fn)
            if info is None:
                row += f"{'-':>22}"
            else:
                cell = f"{len(info['insns'])}"
                if info["branches"]:
                    cell += "  ВЕТКИ:" + ",".join(info["branches"])
                row += f"{cell:>22}"
        print(row)

    print("\nВетвящиеся версии:")
    for fn in ("is_pow2_branchy", "sat_add32_branchy"):
        for t in targets4:
            info = parsed[t].get(fn, {"insns": [], "branches": []})
            print(f"  {t:<22} {fn:<18} insns={len(info['insns']):>2} "
                  f"branches={info['branches']}")

    bad = []
    for t in targets4:
        for fn in FUNCS9:
            info = parsed[t].get(fn)
            if info is None or info["branches"]:
                bad.append((t, fn, info["branches"] if info else None))
    expected = [("rv64gc gcc 16.2", "sat_add32")]
    unexpected = [b for b in bad if (b[0], b[1]) not in expected]
    print("\nВетвления в машинном коде девяти функций:")
    print("  не найдено" if not bad else "  " + str(bad))
    if unexpected:
        print("  НЕОЖИДАННЫЕ (кроме rv64gc sat_add32):", unexpected)
    for t in targets4:
        for fn in ("is_pow2_branchy", "sat_add32_branchy"):
            info = parsed[t].get(fn)
            if info is not None and not info["branches"]:
                print(f"  контроль не сработал: {t} {fn}")


if __name__ == "__main__":
    main()
