#!/usr/bin/env python3
"""Сборка и замеры задания 8. Результаты складываются в results/."""

import csv
import os
import re
import shutil
import statistics
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "src"
BUILD = ROOT / "build"
RES = ROOT / "results"
RUN_DIR = Path(tempfile.mkdtemp(prefix="avk_c8_run_"))
EXE = ".exe" if os.name == "nt" else ""

GCC = shutil.which("gcc") or "gcc"
GXX = shutil.which("g++") or "g++"
CLANG = shutil.which("clang")
CLANGXX = shutil.which("clang++")
OBJDUMP = shutil.which("objdump") or "objdump"
SIZE = shutil.which("size") or "size"
VALGRIND = shutil.which("valgrind")


def bin(name):
    return BUILD / (name + EXE)


def cmd(args, env=None, timeout=240, cwd=None):
    return subprocess.run(
        [str(a) for a in args], cwd=str(cwd or BUILD),
        env=env or os.environ.copy(), capture_output=True, text=True,
        encoding="utf-8", errors="replace", timeout=timeout)


def both(cp):
    return (cp.stdout or "") + (cp.stderr or "")


def clean_paths(text):
    text = text.replace(str(SRC) + os.sep, "src/").replace(str(SRC) + "/", "src/")
    text = text.replace(str(SRC), "src").replace(str(ROOT) + os.sep, "")
    return text.replace("\r", "").replace("\\", "/")


def rcstr(rc):
    if rc == 0:
        return "0"
    if rc in (-1073741819, 3221225477):
        return "0xC0000005"
    return str(rc)


def compiler_build(compiler, flags, src, out, extra=None):
    args = [compiler, *flags, str(SRC / src), "-o", str(BUILD / out)]
    if extra:
        args += extra
    return cmd(args)


def run_bin(name, env=None, timeout=240):
    return cmd([str(BUILD / name)], env=env, timeout=timeout)


def run_asan_bin(name, env=None, timeout=240):
    """ASan на Windows не символизирует пути с кириллицей — запускаем из ASCII-каталога."""
    for lib in BUILD.glob("*.dll"):
        shutil.copy2(lib, RUN_DIR / lib.name)
    for lib in BUILD.glob("*.so"):
        shutil.copy2(lib, RUN_DIR / lib.name)
    dst = RUN_DIR / (name + EXE)
    src_exe = BUILD / (name + EXE)
    if not src_exe.exists():
        src_exe = BUILD / name
        dst = RUN_DIR / name
    shutil.copy2(src_exe, dst)
    return cmd([str(dst)], env=env, timeout=timeout, cwd=RUN_DIR)


def clean_func(asm_text, fn, limit=30):
    m = re.search(r"^[0-9a-f]+ <" + re.escape(fn) + r">:\s*$", asm_text, re.M)
    if not m:
        return fn + ": не найдена"
    block = asm_text[m.end():].split("\n\n", 1)[0]
    out = [fn + ":"]
    for line in block.splitlines():
        mi = re.match(r"^\s*[0-9a-f]+:\s*(.*)$", line)
        if not mi:
            continue
        ins = re.sub(r"\s+", " ", mi.group(1).strip())
        if not ins or ins.startswith(("nop", "nopw", "nopl", "nopq", "data16", "cs nopw", "xchg %ax,%ax")):
            continue
        out.append("    " + ins)
        if len(out) - 1 >= limit:
            break
    return "\n".join(out)


def disasm(obj):
    cp = cmd([OBJDUMP, "-d", "--no-show-raw-insn", str(obj)])
    return clean_paths(both(cp))


# --------------------------------------------------------------------------
# 1. optbench: флаги, размер .text, векторные инструкции, время
# --------------------------------------------------------------------------
def do_optbench():
    builds = [
        ("O0", ["-O0"], "-O0"),
        ("O1", ["-O1"], "-O1"),
        ("O2", ["-O2"], "-O2"),
        ("O3", ["-O3"], "-O3"),
        ("native", ["-O3", "-march=native"], "-O3 -march=native"),
    ]
    rows = []
    for tag, flags, label in builds:
        out = bin("optbench_" + tag)
        cp = compiler_build(GCC, flags, "optbench.c", out.name)
        if cp.returncode != 0:
            raise RuntimeError("optbench build failed: " + both(cp))
        vals = []
        checksum = ""
        for _ in range(5):
            r = run_bin(out.name)
            parts = r.stdout.split()
            if len(parts) >= 2:
                vals.append(float(parts[0]))
                checksum = parts[1]
        time_ns = statistics.median(vals)

        scp = cmd([SIZE, out.name])
        text_bytes = 0
        for line in scp.stdout.splitlines():
            if out.name in line:
                m = re.match(r"\s*(\d+)", line)
                if m:
                    text_bytes = int(m.group(1))

        asm = disasm(out)
        block = re.search(r"^[0-9a-f]+ <add_arrays>:\s*$(.*?)(?=^[0-9a-f]+ <|\Z)",
                          asm, re.M | re.S)
        vec_lines = 0
        vec_kind = "none"
        if block:
            lines = block.group(1).splitlines()
            vec_lines = sum(1 for l in lines if re.search(r"%(?:x|y|z)mm\d", l))
            if vec_lines:
                if re.search(r"%zmm\d", "\n".join(lines)):
                    vec_kind = "zmm"
                elif re.search(r"%ymm\d", "\n".join(lines)):
                    vec_kind = "ymm"
                else:
                    vec_kind = "xmm"
        rows.append({
            "build": tag, "flags": label, "text_bytes": text_bytes,
            "vec_kind": vec_kind, "vec_lines": vec_lines,
            "ns_per_el": f"{time_ns:.4f}", "checksum": checksum,
        })
        print(f"optbench {tag}: {time_ns:.4f} ns/el, .text={text_bytes}, вект={vec_kind}/{vec_lines}")

    with (RES / "optbench.csv").open("w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
        w.writeheader()
        w.writerows(rows)


# --------------------------------------------------------------------------
# 2. Семь случаев UB + UBSan
# --------------------------------------------------------------------------
UB_CASES = [
    (1, "x + 1 > x, x = INT_MAX"),
    (2, "x << 8, x = -1"),
    (3, "x << 64, x = 1"),
    (4, "разыменование NULL до проверки"),
    (5, "elements[i], i <= 10 при elements[10]"),
    (6, "чтение int через short *"),
    (7, "чтение неинициализированной локальной"),
]


def ubsan_line(text):
    lines = [clean_paths(l).strip() for l in text.splitlines() if "runtime error:" in l]
    if not lines:
        return "not caught (rc=0)"
    line = lines[0]
    m = re.search(r"case\d\.c:(\d+:\d+): runtime error: (.*)$", line)
    if m:
        return f"line {m.group(1)}: {m.group(2)}"
    return line


def do_ub(asm_parts):
    rows = []
    details = []
    for n, title in UB_CASES:
        vals = {}
        src = f"ub/case{n}.c"
        for opt in ("O0", "O2"):
            out = bin(f"ub{n}_gcc_{opt}")
            compiler_build(GCC, ["-std=c17", f"-{opt}"], src, out.name)
            r = run_bin(out.name)
            text = (r.stdout.strip() or r.stderr.strip()) if r.returncode == 0 else "crash " + rcstr(r.returncode)
            vals[f"gcc_{opt}"] = text if text else "—"
            if r.returncode != 0:
                vals[f"gcc_{opt}"] = "crash " + rcstr(r.returncode)

        for opt in ("O1", "O2"):
            if not CLANG:
                vals[f"ubsan_{opt}"] = "clang недоступен"
                continue
            out = bin(f"ub{n}_ubsan_{opt}")
            cp = compiler_build(CLANG, ["-std=c17", f"-{opt}", "-g",
                                        "-fsanitize=undefined", "-fno-sanitize-recover=all"],
                                src, out.name)
            if cp.returncode != 0:
                vals[f"ubsan_{opt}"] = "build failed: " + clean_paths(both(cp).strip().splitlines()[0])
                continue
            env = os.environ.copy()
            env["UBSAN_OPTIONS"] = "print_stacktrace=1"
            r = run_bin(out.name, env=env)
            if r.returncode == 0:
                vals[f"ubsan_{opt}"] = "not caught (rc=0)"
            else:
                vals[f"ubsan_{opt}"] = ubsan_line(both(r))
        rows.append({"case": n, **vals})
        details.append(f"=== case{n}: {title}")
        details.append(f"gcc -O0: {vals['gcc_O0']}")
        details.append(f"gcc -O2: {vals['gcc_O2']}")
        details.append(f"UBSan -O1: {vals['ubsan_O1']}")
        details.append(f"UBSan -O2: {vals['ubsan_O2']}")
        print(f"UB case{n}: gcc O0={vals['gcc_O0']!r} O2={vals['gcc_O2']!r}; "
              f"ubsan O1={vals['ubsan_O1']!r} O2={vals['ubsan_O2']!r}")

    with (RES / "ub.csv").open("w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=["case", "gcc_O0", "gcc_O2", "ubsan_O1", "ubsan_O2"])
        w.writeheader()
        w.writerows(rows)

    # case2 в C++20: сдвиг отрицательного значения определён
    if shutil.which(GXX):
        for opt in ("O0", "O2"):
            out = bin(f"ub2_cpp20_{opt}")
            cp = cmd([GXX, "-x", "c++", "-std=c++20", f"-{opt}",
                      str(SRC / "ub/case2.c"), "-o", str(out)])
            if cp.returncode == 0:
                r = run_bin(out.name)
                details.append(f"case2 как C++20 ({opt}): {r.stdout.strip()} (код {rcstr(r.returncode)})")

    (RES / "ub.txt").write_text("\n".join(details) + "\n", encoding="utf-8")

    # ассемблер для ub-случаев
    for n in range(1, 8):
        for opt in ("O0", "O2"):
            obj = BUILD / f"ub{n}_{opt}.o"
            cp = cmd([GCC, "-std=c17", f"-{opt}", "-c", str(SRC / "ub" / f"case{n}.c"),
                      "-o", str(obj)])
            if cp.returncode != 0:
                continue
        asm = disasm(BUILD / f"ub{n}_O2.o")
        fn = {1: "f", 2: "g", 3: "h", 4: "deref_then_check",
              5: "contains", 6: "foo", 7: "uninit_value"}[n]
        asm_parts.append(f"=== UB case{n}: {fn} (gcc -O0 и -O2)")
        asm0 = disasm(BUILD / f"ub{n}_O0.o")
        asm_parts.append(clean_func(asm0, fn, 14))
        asm_parts.append(clean_func(asm, fn, 14))


# --------------------------------------------------------------------------
# 3. ASan
# --------------------------------------------------------------------------
ASAN_CASES = [
    ("heap", "asan/heap.c", "-O0"),
    ("stack", "asan/stack.c", "-O1"),
    ("global", "asan/global.c", "-O1"),
    ("uaf", "asan/uaf.c", "-O1"),
    ("uar", "asan/uar.c", "-O0"),
]


def asan_keys(text):
    keep = []
    for line in text.splitlines():
        s = clean_paths(line).strip()
        if re.search(r"(ERROR|SUMMARY): AddressSanitizer", s) or \
           re.match(r"^(READ|WRITE) of size", s) or \
           "is located" in s or ("#0 " in s and re.search(r"\bin (main|bad|make_list)\b", s)):
            if len(s) > 220:
                s = s[:217] + "..."
            keep.append(s)
    return keep


def do_asan(asm_parts):
    out_lines = []
    out_lines.append("=== ASan (clang, ключевые строки)")
    if not CLANG:
        out_lines.append("clang не найден — ASan не проверялся")
        (RES / "asan.txt").write_text("\n".join(out_lines) + "\n", encoding="utf-8")
        return
    for name, src, opt in ASAN_CASES:
        out = bin("asan_" + name)
        extra = []
        env = os.environ.copy()
        env.pop("ASAN_OPTIONS", None)
        if name == "uar":
            extra = ["-fsanitize-address-use-after-return=always"]
            env["ASAN_OPTIONS"] = "detect_stack_use_after_return=1"
        cp = compiler_build(CLANG, [opt, "-g", "-fno-omit-frame-pointer", "-fsanitize=address"],
                            src, out.name, extra=extra)
        out_lines.append(f"--- {name} ({opt}, {src})")
        if cp.returncode != 0:
            out_lines.append("сборка не удалась: " + clean_paths(both(cp).strip().splitlines()[0]))
            continue
        r = run_asan_bin(out.name, env=env)
        keys = asan_keys(both(r))
        out_lines.append(f"код {rcstr(r.returncode)}")
        out_lines.extend(keys if keys else ["нет отчёта"])
        print(f"asan {name}: rc={r.returncode}, {len(keys)} ключевых строк")

    # heap на -O1: запись не наблюдается и удаляется оптимизатором
    out = bin("asan_heap_O1")
    cp = compiler_build(CLANG, ["-O1", "-g", "-fno-omit-frame-pointer", "-fsanitize=address"],
                        "asan/heap.c", out.name)
    if cp.returncode == 0:
        r = run_asan_bin(out.name)
        keys = asan_keys(both(r))
        out_lines.append("--- heap -O1 (проверка, что ASan может промолчать)")
        out_lines.append(f"код {rcstr(r.returncode)}")
        out_lines.extend(keys if keys else ["нет отчёта: запись p[24] и выделение удалены оптимизатором"])

    # библиотека: без ASan, ASan-приложение + обычная библиотека, обе с ASan
    out_lines.append("=== Библиотека lib.c (ошибка p[n] при n+1 элементах)")
    lx = ".dll" if os.name == "nt" else ".so"
    implib = ["-Wl,--out-implib,libfoo.dll.a"] if os.name == "nt" else []
    implib_a = ["-Wl,--out-implib,libfoo_asan.dll.a"] if os.name == "nt" else []
    env = os.environ.copy()
    env.pop("ASAN_OPTIONS", None)
    if os.name != "nt":
        env["LD_LIBRARY_PATH"] = str(RUN_DIR) + os.pathsep + str(BUILD)
    cp_plain_lib = cmd([CLANG, "-shared", "-fPIC", "-g", str(SRC / "lib/lib.c"),
                        "-o", str(BUILD / ("libfoo" + lx)), *implib])
    cp_plain_main = cmd([CLANG, "-g", str(SRC / "lib/main.c"), "-L" + str(BUILD),
                         "-lfoo", "-o", str(bin("lib_plain"))])
    r_plain = run_asan_bin("lib_plain", env=env) if cp_plain_main.returncode == 0 else None
    out_lines.append("обычная программа + обычная библиотека: " +
                     (f"{r_plain.stdout.strip()} (код {rcstr(r_plain.returncode)})" if r_plain else "сборка не удалась"))

    cp_asan_main = cmd([CLANG, "-g", "-fsanitize=address", str(SRC / "lib/main.c"),
                        "-L" + str(BUILD), "-lfoo", "-o", str(bin("lib_asan_main_plain_lib"))])
    if cp_asan_main.returncode == 0:
        r = run_asan_bin("lib_asan_main_plain_lib", env=env)
        keys = asan_keys(both(r))
        out_lines.append("ASan-программа + обычная библиотека: "
                         f"код {rcstr(r.returncode)}; " + ("; ".join(keys) if keys else "отчёта нет"))

    cp_asan_lib = cmd([CLANG, "-shared", "-fPIC", "-g", "-fsanitize=address",
                       str(SRC / "lib/lib.c"), "-o", str(BUILD / ("libfoo_asan" + lx)), *implib_a])
    cp_asan_both = cmd([CLANG, "-g", "-fsanitize=address", str(SRC / "lib/main.c"),
                        "-L" + str(BUILD), "-lfoo_asan", "-o", str(bin("lib_asan_both"))])
    if cp_asan_lib.returncode == 0 and cp_asan_both.returncode == 0:
        r = run_asan_bin("lib_asan_both", env=env)
        keys = asan_keys(both(r))
        out_lines.append("ASan-программа + ASan-библиотека: " +
                         f"код {rcstr(r.returncode)}")
        out_lines.extend(keys[:5] if keys else ["отчёта нет"])
    else:
        out_lines.append("ASan-библиотека: сборка не удалась")

    (RES / "asan.txt").write_text("\n".join(out_lines) + "\n", encoding="utf-8")


# --------------------------------------------------------------------------
# 4-5. MSan / LSan / TSan / Valgrind и цена инструментов
# --------------------------------------------------------------------------
def do_tools():
    lines = []
    if CLANG:
        lines.append("clang: " + both(cmd([CLANG, "--version"])).splitlines()[0])
    else:
        lines.append("clang: не найден")
    lines.append("gcc: " + both(cmd([GCC, "--version"])).splitlines()[0])
    lines.append("valgrind: " + ("не найден в PATH (хост Windows)" if not VALGRIND else VALGRIND))
    lines.append("")

    if CLANG:
        out = bin("uninit_msan")
        cp = compiler_build(CLANG, ["-O1", "-g", "-fsanitize=memory"], "tools/uninit.c", out.name)
        msg = clean_paths(both(cp).strip().splitlines()[0]) if cp.returncode != 0 or both(cp).strip() else "собрано"
        lines.append("MSan (clang -O1 -g -fsanitize=memory tools/uninit.c):")
        lines.append("  код сборки " + str(cp.returncode) + (": " + msg if msg else ""))
    else:
        lines.append("MSan: clang не найден")

    if CLANG:
        out = bin("leak_asan")
        cp = compiler_build(CLANG, ["-O1", "-g", "-fsanitize=address"], "tools/leak.c", out.name)
        lines.append("LSan/leak (clang -O1 -g -fsanitize=address tools/leak.c):")
        if cp.returncode == 0:
            env = os.environ.copy()
            env.pop("ASAN_OPTIONS", None)
            r0 = run_bin(out.name, env=env)
            lines.append(f"  обычный запуск: код {rcstr(r0.returncode)}, вывод: {both(r0).strip() or 'пусто'}")
            env["ASAN_OPTIONS"] = "detect_leaks=1"
            r1 = run_bin(out.name, env=env)
            txt = clean_paths(both(r1).strip())
            lines.append(f"  ASAN_OPTIONS=detect_leaks=1: код {rcstr(r1.returncode)}")
            lines.extend("  " + l.strip() for l in txt.splitlines()[:2])
        else:
            lines.append("  сборка не удалась: " + clean_paths(both(cp).strip().splitlines()[0]))

    if CLANGXX or CLANG:
        if CLANGXX:
            cxx = CLANGXX
        else:
            cxx = str(Path(CLANG).with_name("clang++" + (".exe" if os.name == "nt" else "")))
        out = bin("race_tsan")
        cp = compiler_build(cxx, ["-O1", "-g", "-fsanitize=thread", "-pthread"], "tools/race.cpp", out.name)
        lines.append("TSan (clang++ -O1 -g -fsanitize=thread -pthread tools/race.cpp):")
        if cp.returncode == 0:
            lines.append("  собрано (неожиданно для этой платформы)")
        else:
            lines.append("  ошибка: " + clean_paths(both(cp).strip().splitlines()[0]))

    # обычные сборки примеров из п. 4
    lines.append("")
    lines.append("=== Обычные сборки примеров MSan/LSan/TSan ===")
    g = shutil.which("g++") or "g++"
    tests = [
        ("uninit (gcc -O0)", [GCC, "-O0", str(SRC / "tools/uninit.c"), "-o", str(bin("uninit_plain"))], "uninit_plain"),
        ("leak (gcc -O1)", [GCC, "-O1", str(SRC / "tools/leak.c"), "-o", str(bin("leak_plain"))], "leak_plain"),
        ("race (g++ -O2 -pthread)", [g, "-O2", "-pthread", str(SRC / "tools/race.cpp"), "-o", str(bin("race_plain"))], "race_plain"),
    ]
    for label, args, exe in tests:
        cp = cmd(args)
        if cp.returncode != 0:
            lines.append(label + ": сборка не удалась")
            continue
        try:
            r = run_bin(exe, timeout=20)
            out = both(r).strip().splitlines()
            lines.append(f"{label}: код {rcstr(r.returncode)}, вывод: {out[0] if out else 'пусто'}")
        except subprocess.TimeoutExpired:
            lines.append(label + ": превышен таймаут")

    lines.append("")
    lines.append("=== Обычные сборки ASan-примеров (без -fsanitize, для Valgrind)")
    plain_cases = [
        ("heap (gcc -O0 -g)", ["-O0", "-g"], "asan/heap.c", "plain_heap"),
        ("stack (gcc -O1 -g)", ["-O1", "-g"], "asan/stack.c", "plain_stack"),
        ("global (gcc -O1 -g)", ["-O1", "-g"], "asan/global.c", "plain_global"),
        ("uaf (gcc -O0 -g)", ["-O0", "-g"], "asan/uaf.c", "plain_uaf"),
        ("uar (gcc -O0 -g)", ["-O0", "-g"], "asan/uar.c", "plain_uar"),
    ]
    for label, flags, src, exe in plain_cases:
        cp = compiler_build(GCC, flags, src, exe + EXE)
        if cp.returncode != 0:
            lines.append(label + ": сборка не удалась")
            continue
        r = run_bin(exe + EXE, timeout=20)
        out = both(r).strip().splitlines()
        lines.append(f"{label}: код {rcstr(r.returncode)}, вывод: {out[0] if out else 'пусто'}")

    lines.append("")
    lines.append("=== Valgrind ===")
    lines.append("На Windows-хосте valgrind отсутствует; команды для Linux — в REPORT.md.")
    (RES / "tools.txt").write_text("\n".join(lines) + "\n", encoding="utf-8")


def do_overhead():
    builds = []
    out_g = bin("slow_gcc")
    cp = compiler_build(GCC, ["-O2", "-g"], "slow.c", out_g.name)
    if cp.returncode == 0:
        builds.append(("gcc-normal", "gcc", "-O2 -g", out_g.name))
    if CLANG:
        for tag, flags in (("clang-normal", "-O2 -g"),
                           ("clang-asan", "-O2 -g -fsanitize=address"),
                           ("clang-ubsan", "-O2 -g -fsanitize=undefined")):
            out = bin("slow_" + tag.replace("-", "_"))
            cp = compiler_build(CLANG, flags.split(), "slow.c", out.name)
            if cp.returncode == 0:
                builds.append((tag, "clang", flags, out.name))
    rows = []
    for tag, comp, flags, exe in builds:
        vals = []
        for _ in range(5):
            r = run_bin(exe, timeout=300)
            if r.returncode == 0 and r.stdout.strip():
                vals.append(float(r.stdout.split()[0]))
        if not vals:
            continue
        sec = statistics.median(vals)
        rows.append([tag, comp, flags, sec, tag])
        print(f"slow {tag}: {sec:.4f} s")
    by_tag = {r[0]: r[3] for r in rows}
    final = []
    for tag, comp, flags, sec, _ in rows:
        ratio_g = sec / by_tag.get("gcc-normal", sec)
        ratio_c = sec / by_tag.get("clang-normal", sec) if "clang-normal" in by_tag else ""
        final.append({
            "build": tag, "compiler": comp, "flags": flags,
            "seconds_median": f"{sec:.6f}",
            "ratio_to_gcc": f"{ratio_g:.2f}",
            "ratio_to_clang": (f"{ratio_c:.2f}" if ratio_c != "" else ""),
        })
    with (RES / "slow.csv").open("w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=["build", "compiler", "flags", "seconds_median",
                                          "ratio_to_gcc", "ratio_to_clang"])
        w.writeheader()
        w.writerows(final)


# --------------------------------------------------------------------------
# 6. Алиасинг и restrict
# --------------------------------------------------------------------------
def do_alias(asm_parts):
    info = []

    def vec_lines(flags):
        cp = cmd([GCC, *flags, "-fopt-info-vec-all", str(SRC / "alias.c"),
                  "-c", "-o", str(BUILD / "alias_tmp.o")])
        out = []
        for line in clean_paths(both(cp)).splitlines():
            line = line.strip()
            if re.search(r"optimized:.*(?:vectorized|versioned)|loop versioned|couldn't vectorize loop", line):
                out.append(line)
        return out

    for label, flags in (("-O2", ["-O2"]),
                         ("-O2 -fno-strict-aliasing", ["-O2", "-fno-strict-aliasing"]),
                         ("-O3", ["-O3"]),
                         ("-O3 -fno-strict-aliasing", ["-O3", "-fno-strict-aliasing"])):
        info.append(f"=== gcc {label} -fopt-info-vec-all (ключевые строки)")
        ls = vec_lines(flags)
        info.extend(ls if ls else ["(нет сообщений о векторизации)"])
        info.append("")

    # объект для ассемблера
    for label, flags in (("O2", ["-O2"]), ("O3", ["-O3"])):
        cp = cmd([GCC, *flags, "-c", str(SRC / "alias.c"), "-o", str(BUILD / f"alias_{label}.o")])
        if cp.returncode != 0:
            raise RuntimeError("alias build failed: " + both(cp))

    for opt in ("O2", "O3"):
        out = bin(f"alias_overlap_{opt}")
        cp = compiler_build(GCC, [f"-{opt}", "-DOVERLAP_MAIN"], "alias.c", out.name)
        if cp.returncode != 0:
            info.append(f"overlap {opt}: сборка не удалась")
            continue
        r = run_bin(out.name)
        info.append(f"=== Перекрытие буферов (gcc -{opt} -DOVERLAP_MAIN)")
        info.append(r.stdout.strip())
        info.append("")
    (RES / "alias.txt").write_text("\n".join(info) + "\n", encoding="utf-8")

    asm2 = disasm(BUILD / "alias_O2.o")
    asm3 = disasm(BUILD / "alias_O3.o")
    asm_parts.append("=== alias.c: add3 (без restrict, gcc -O3)")
    asm_parts.append(clean_func(asm3, "add3", 42))
    asm_parts.append("=== alias.c: add3_restrict (gcc -O2)")
    asm_parts.append(clean_func(asm2, "add3_restrict", 24))
    asm_parts.append("=== alias.c: copy2 (без restrict, gcc -O3)")
    asm_parts.append(clean_func(asm3, "copy2", 42))
    asm_parts.append("=== alias.c: copy2_restrict (gcc -O3)")
    asm_parts.append(clean_func(asm3, "copy2_restrict", 24))


# --------------------------------------------------------------------------
# 7. Контракты: [[assume]], __builtin_assume_aligned, __builtin_unreachable
# --------------------------------------------------------------------------
def do_contracts(asm_parts):
    lines = []
    # half.cpp
    out = bin("half")
    cp = compiler_build(GXX, ["-std=c++23", "-O2"], "contracts/half.cpp", out.name)
    lines.append("=== half.cpp (g++ -std=c++23 -O2)")
    if cp.returncode == 0:
        r = run_bin(out.name)
        lines.append("запуск: " + r.stdout.strip())
        obj = BUILD / "half.o"
        cmd([GXX, "-std=c++23", "-O2", "-c", str(SRC / "contracts/half.cpp"), "-o", str(obj)])
        asm = disasm(obj)
        ha = clean_func(asm, "_Z11half_assumei", 8)
        hp = clean_func(asm, "_Z10half_plaini", 10)
        lines.append(ha)
        lines.append(hp)
        asm_parts.append("=== half.cpp: half_assume и half_plain (g++ -std=c++23 -O2)")
        asm_parts.append(ha)
        asm_parts.append(hp)
    else:
        lines.append("сборка не удалась: " + clean_paths(both(cp).strip().splitlines()[0]))
    lines.append("")

    # align.c
    out = bin("align")
    cp = compiler_build(GCC, ["-O2"], "contracts/align.c", out.name)
    lines.append("=== align.c (gcc -O2)")
    if cp.returncode == 0:
        r = run_bin(out.name)
        lines.append(f"обычный запуск (x86 не падает на невыровненном доступе): {r.stdout.strip()} (код {rcstr(r.returncode)})")
        obj = BUILD / "align.o"
        cmd([GCC, "-O2", "-c", str(SRC / "contracts/align.c"), "-o", str(obj)])
        asm_parts.append("=== align.c: load_aligned (gcc -O2)")
        asm_parts.append(clean_func(disasm(obj), "load_aligned", 10))
    else:
        lines.append("сборка не удалась")
    if CLANG:
        out = bin("align_ubsan")
        cp = compiler_build(CLANG, ["-O2", "-g", "-fsanitize=undefined", "-fno-sanitize-recover=all"],
                            "contracts/align.c", out.name)
        if cp.returncode == 0:
            r = run_bin(out.name)
            txt = both(r)
            er = [clean_paths(l).strip() for l in txt.splitlines() if "runtime error:" in l or "note: address is" in l]
            lines.append("UBSan (clang -O2 -fsanitize=undefined): " +
                         (er[0] if er else "нет сообщения") +
                         ((" | " + er[1]) if len(er) > 1 else ""))
            lines.append(f"код {rcstr(r.returncode)}")
        else:
            lines.append("UBSan-сборка не удалась: " + clean_paths(both(cp).strip().splitlines()[0]))
    lines.append("")

    # unreachable.c
    out = bin("unreachable")
    cp = compiler_build(GCC, ["-O2"], "contracts/unreachable.c", out.name)
    lines.append("=== unreachable.c (gcc -O2)")
    if cp.returncode == 0:
        r = run_bin(out.name)
        lines.append("запуск: " + r.stdout.strip())
        obj = BUILD / "unreachable.o"
        cmd([GCC, "-O2", "-c", str(SRC / "contracts/unreachable.c"), "-o", str(obj)])
        asm = disasm(obj)
        ub = clean_func(asm, "classify_ub", 12)
        safe = clean_func(asm, "classify_safe", 14)
        lines.append(ub)
        lines.append(safe)
        asm_parts.append("=== unreachable.c: classify_ub и classify_safe (gcc -O2)")
        asm_parts.append(ub)
        asm_parts.append(safe)
    else:
        lines.append("сборка не удалась")
    if CLANG:
        out = bin("unreachable_ubsan")
        cp = compiler_build(CLANG, ["-O2", "-g", "-fsanitize=undefined", "-fno-sanitize-recover=all"],
                            "contracts/unreachable.c", out.name)
        if cp.returncode == 0:
            r = run_bin(out.name)
            txt = both(r)
            er = [clean_paths(l).strip() for l in txt.splitlines() if "runtime error:" in l]
            lines.append("UBSan (clang -O2): " + (er[0] if er else "нет сообщения") +
                         f" (код {rcstr(r.returncode)})")
        else:
            lines.append("UBSan-сборка не удалась: " + clean_paths(both(cp).strip().splitlines()[0]))
    (RES / "contracts.txt").write_text("\n".join(lines) + "\n", encoding="utf-8")


# --------------------------------------------------------------------------
# 8. Inline asm
# --------------------------------------------------------------------------
def do_asm_section(asm_parts):
    lines = []
    out = bin("asm_add")
    cp = compiler_build(GCC, ["-O2"], "asm/add.c", out.name)
    lines.append("=== add.c (gcc -O2): asm add vs normal add")
    if cp.returncode == 0:
        r = run_bin(out.name)
        lines.append(f"код {rcstr(r.returncode)}")
        lines.append(r.stdout.strip())
        obj = BUILD / "asm_add.o"
        cmd([GCC, "-O2", "-c", str(SRC / "asm/add.c"), "-o", str(obj)])
        asm = disasm(obj)
        a1 = clean_func(asm, "add_normal", 8)
        a2 = clean_func(asm, "add_asm", 8)
        lines.append(a1)
        lines.append(a2)
        asm_parts.append("=== asm/add.c (gcc -O2)")
        asm_parts.append(a1)
        asm_parts.append(a2)
    else:
        lines.append("сборка не удалась")
    lines.append("")

    lines.append("=== rdtsc.c (gcc -O2)")
    out = bin("asm_rdtsc")
    cp = compiler_build(GCC, ["-O2"], "asm/rdtsc.c", out.name)
    if cp.returncode == 0:
        r = run_bin(out.name)
        lines.append(r.stdout.strip())
    else:
        lines.append("сборка не удалась: " + clean_paths(both(cp).strip().splitlines()[0]))
    lines.append("")

    lines.append("=== vol.c: GCC и Clang, -O2")
    for tag, comp in (("gcc", GCC), ("clang", CLANG)):
        if not comp:
            lines.append(f"{tag}: компилятор не найден")
            continue
        out = bin("vol_" + tag)
        cp = compiler_build(comp, ["-O2"], "asm/vol.c", out.name)
        if cp.returncode != 0:
            lines.append(f"{tag}: сборка не удалась")
            continue
        r = run_bin(out.name)
        lines.append(f"--- {tag}, запуск:")
        lines.append(r.stdout.strip())
        obj = BUILD / f"vol_{tag}.o"
        cmd([comp, "-O2", "-c", str(SRC / "asm/vol.c"), "-o", str(obj)])
        asm = disasm(obj)
        for fn in ("delta_plain", "delta_volatile", "delta_memory"):
            s = clean_func(asm, fn, 14)
            lines.append(f"[{tag}] " + s)
            asm_parts.append(f"=== vol.c: {fn} ({tag} -O2)")
            asm_parts.append(s)
    (RES / "asm_bench.txt").write_text("\n".join(lines) + "\n", encoding="utf-8")


def main():
    if BUILD.exists():
        shutil.rmtree(BUILD)
    BUILD.mkdir(parents=True, exist_ok=True)
    RES.mkdir(parents=True, exist_ok=True)

    asm_parts = []
    do_optbench()
    do_ub(asm_parts)
    do_asan(asm_parts)
    do_tools()
    do_overhead()
    do_alias(asm_parts)
    do_contracts(asm_parts)
    do_asm_section(asm_parts)
    (RES / "asm.txt").write_text("\n\n".join(asm_parts) + "\n", encoding="utf-8")
    shutil.rmtree(RUN_DIR, ignore_errors=True)
    print("готово: результаты в results/")


if __name__ == "__main__":
    main()
