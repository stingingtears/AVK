#!/usr/bin/env python3
"""Замеры задания 7: части A-E, PGO, CSV и ключевой ассемблер."""

import re
import shutil
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "src"
RES = ROOT / "results"
BASE = ["-O2", "-fno-tree-vectorize"]
BRANCHY = BASE + ["-fno-if-conversion", "-fno-if-conversion2"]
EALIGN = ["-O2", "-fno-inline", "-falign-functions=16"]
ASM = []
COLD = []


def run_lines(exe, *args):
    cp = subprocess.run([str(RES / exe), *map(str, args)],
                        capture_output=True, text=True, check=True)
    return [line for line in cp.stdout.splitlines() if line.strip()]


def save_csv(name, fields, rows):
    import csv
    with (RES / name).open("w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=fields, extrasaction="ignore")
        w.writeheader()
        w.writerows(rows)
    print(f"{name}: {len(rows)} строк")


def check_same(rows, keys, what):
    groups = {}
    for r in rows:
        groups.setdefault(tuple(r[k] for k in keys), set()).add(r["checksum"])
    bad = {k: v for k, v in groups.items() if len(v) != 1}
    if bad:
        raise RuntimeError(f"контрольные суммы не совпали ({what}): {bad}")


def part_a():
    rows = []
    for line in run_lines("part_a_branchy.exe", "a", "if"):
        impl, order, P, ns, chk = line.split(",")
        rows.append({"impl": "if", "build": "branchy", "order": order,
                     "P": int(P), "ns_per_el": f"{float(ns):.4f}",
                     "checksum": int(chk)})
    for which in ("ternary", "arith", "all"):
        for line in run_lines("part_a.exe", "a", which):
            impl, order, P, ns, chk = line.split(",")
            rows.append({"impl": impl, "build": "normal", "order": order,
                         "P": int(P), "ns_per_el": f"{float(ns):.4f}",
                         "checksum": int(chk)})
    check_same([r for r in rows if r["impl"] != "all"], ("order", "P"), "A")
    save_csv("part_a.csv", ["impl", "build", "order", "P", "ns_per_el",
                            "checksum"], rows)

    small = []
    with tempfile.TemporaryDirectory() as td:
        for impl, exe, which in (("if", "part_a_branchy.exe", "if"),
                                 ("ternary", "part_a.exe", "ternary"),
                                 ("arith", "part_a.exe", "arith"),
                                 ("all", "part_a.exe", "all")):
            out = Path(td) / f"{impl}.csv"
            run_lines(exe, "a_small", which, out)
            for line in out.read_text(encoding="utf-8").splitlines():
                w, order, P, ns, chk = line.split(",")
                small.append({"impl": w, "build": "branchy" if w == "if" else "normal",
                              "order": order, "P": int(P),
                              "ns_per_el": f"{float(ns):.4f}",
                              "checksum": int(chk)})
    check_same([r for r in small if r["impl"] != "all"], ("order",), "A small")
    save_csv("part_a_small.csv", ["impl", "build", "order", "P", "ns_per_el",
                                  "checksum"], small)


def part_b():
    rows = []
    for ds in ("random", "fixed", "alternating"):
        for line in run_lines("part_b_branchy.exe", "b", ds, "branchy"):
            func, impl, dataset, ns, chk = line.split(",")
            rows.append({"func": func, "impl": impl, "dataset": dataset,
                         "ns_per_call": f"{float(ns):.4f}",
                         "checksum": int(chk)})
        for impl in ("ternary", "mask"):
            for line in run_lines("part_b.exe", "b", ds, impl):
                func, impl2, dataset, ns, chk = line.split(",")
                rows.append({"func": func, "impl": impl,
                             "dataset": dataset,
                             "ns_per_call": f"{float(ns):.4f}",
                             "checksum": int(chk)})
    check_same(rows, ("func", "dataset"), "B")
    for impl, exe in (("if", "part_b_branchy.exe"), ("goto", "part_b_branchy.exe"),
                      ("safe_branchless", "part_b.exe")):
        line = run_lines(exe, "shortcircuit", impl)[0]
        func, impl2, dataset, ns, chk = line.split(",")
        rows.append({"func": "add", "impl": impl, "dataset": dataset,
                     "ns_per_call": f"{float(ns):.4f}", "checksum": int(chk)})
    check_same([r for r in rows if r["func"] == "add"], ("func",), "B add")
    save_csv("part_b.csv", ["func", "impl", "dataset", "ns_per_call",
                            "checksum"], rows)


def part_c():
    rows = []
    for what in ("ascii", "partition", "flags"):
        for line in run_lines("part_c.exe", what):
            group, variant, ns, extra, chk = line.split(",")
            rows.append({"group": group, "variant": variant,
                         "ns_per_el": f"{float(ns):.4f}",
                         "ns_partition": f"{float(extra):.4f}",
                         "checksum": int(chk)})
    for r in rows:
        subgroup = r["variant"].split("_")[0] if r["group"] == "flags" else r["group"]
        r["_key"] = subgroup
    check_same(rows, ("_key",), "C")
    for r in rows:
        del r["_key"]
    save_csv("part_c.csv", ["group", "variant", "ns_per_el", "ns_partition",
                            "checksum"], rows)


def part_d():
    rows = []
    raw = run_lines("part_d.exe", "10", "24")
    for line in raw:
        version, e, n, ns, iters, chk = line.split(",")
        rows.append({"version": version, "e": int(e), "n": int(n),
                     "ns_per_query": f"{float(ns):.4f}",
                     "checksum": int(chk)})
    check_same(rows, ("e",), "D")
    save_csv("part_d.csv", ["version", "e", "n", "ns_per_query",
                            "checksum"], rows)


def part_e():
    rows = []
    for line in run_lines("part_e.exe"):
        kind, seq, ns, chk = line.split(",")
        rows.append({"kind": kind, "seq": seq, "ns_per_call": f"{float(ns):.4f}",
                     "checksum": int(chk)})
    save_csv("part_e.csv", ["kind", "seq", "ns_per_call", "checksum"], rows)

    arows = []
    for tag, exe in (("align1", "part_e_align1.exe"),
                     ("align16", "part_e.exe"),
                     ("align64", "part_e_align64.exe")):
        for line in run_lines(exe):
            kind, seq, ns, chk = line.split(",")
            arows.append({"align": tag, "kind": kind, "seq": seq,
                          "ns_per_call": f"{float(ns):.4f}",
                          "checksum": int(chk)})
    check_same(arows, ("kind", "seq"), "E align")
    save_csv("align.csv", ["align", "kind", "seq", "ns_per_call",
                           "checksum"], arows)

    cp = subprocess.run([str(RES / "part_e.exe"), "cold", "100"],
                        capture_output=True, text=True, check=True)
    COLD.append("=== E: cold-обработчик (rare_error) ===")
    COLD.append("Вывод `part_e.exe cold 100`: " +
               " | ".join(x for x in (cp.stdout.strip() + " " + cp.stderr.strip()).splitlines() if x))
    for args in (["-h"], ["-t"]):
        out = subprocess.run(["objdump", *args, str(RES / "part_e.exe")],
                             capture_output=True, text=True, check=True).stdout
        keep = []
        for line in out.splitlines():
            if args == ["-h"]:
                if ".text" in line and "text" not in keep:
                    keep.append(line.strip())
            elif any(k in line for k in ("rare_error", "hot_work")):
                keep.append(line.strip())
        COLD.append("objdump " + " ".join(args) + ":")
        COLD.extend(keep)


def gcc_work(work, args):
    cp = subprocess.run(["gcc", *args], cwd=work, capture_output=True,
                        text=True, encoding="utf-8", errors="replace")
    if cp.returncode != 0:
        raise RuntimeError(f"gcc {' '.join(args)}:\n{cp.stderr}")
    return cp.stderr


def eval_one(exe, order, P, cwd):
    cp = subprocess.run([str(exe), "a_one", "if", order, str(P)],
                        cwd=cwd, capture_output=True, text=True, check=True)
    parts = cp.stdout.strip().splitlines()[-1].split(",")
    return float(parts[4]), int(parts[5])


def build_pgo(root, tag, train_p, extra):
    d = root / tag
    d.mkdir()
    shutil.copy(SRC / "part_a.c", d / "part_a.c")
    exe = d / "pgo_build.exe"
    gcc_work(d, BRANCHY + ["-fprofile-generate=prof", "part_a.c",
                           "-o", "pgo_build.exe"])
    run = subprocess.run([str(exe), "a_one", "if", "random", str(train_p)],
                         cwd=d, capture_output=True, text=True, check=True)
    err = gcc_work(d, BRANCHY + ["-fprofile-use=prof", "-fprofile-correction",
                                 *extra, "part_a.c", "-o", "pgo_build.exe"])
    if "profile count data file not found" in err:
        raise RuntimeError(f"{tag}: профиль не найден:\n{err}")
    return exe


def objdump_func(exe, fn, limit=40):
    out = subprocess.run(["objdump", "-d", "--no-show-raw-insn", str(exe)],
                         capture_output=True, text=True, check=True).stdout
    lines = out.splitlines()
    pat = re.compile(r"^[0-9a-f]+ <" + re.escape(fn) + r">:$")
    start = next((i for i, l in enumerate(lines) if pat.match(l)), None)
    if start is None:
        return f"{fn}: не найдена"
    res = [lines[start]]
    for line in lines[start + 1:]:
        if re.match(r"^[0-9a-f]+ <.*>:$", line):
            break
        if line.strip():
            res.append(line.rstrip())
        if len(res) >= limit:
            break
    return "\n".join(res)


def pgo():
    rows = []
    base_exe = RES / "part_a_branchy.exe"
    for P in (0, 25, 50, 75, 100):
        ns, chk = eval_one(base_exe, "random", P, RES)
        rows.append({"version": "base", "train_P": "", "order": "random",
                     "P": P, "ns_per_el": f"{ns:.4f}", "checksum": chk})
    with tempfile.TemporaryDirectory(prefix="avk_pgo_") as td:
        root = Path(td)
        variants = [
            ("pgo_vec", 50, [], "pgo_vec"),
            ("pgo_vec_unrep", 0, [], "pgo_vec_unrep"),
            ("pgo_novec", 50, ["-fno-tree-vectorize"], "pgo_novec"),
            ("pgo_novec_unrep", 0, ["-fno-tree-vectorize"], "pgo_novec_unrep"),
        ]
        exes = {}
        for tag, train_p, extra, _ in variants:
            exes[tag] = build_pgo(root, tag, train_p, extra)
        for tag, train_p, _, _ in variants:
            for P in (0, 25, 50, 75, 100):
                ns, chk = eval_one(exes[tag], "random", P, Path(root / tag))
                rows.append({"version": tag, "train_P": train_p,
                             "order": "random", "P": P,
                             "ns_per_el": f"{ns:.4f}", "checksum": chk})
        ASM.append("=== F: PGO, sum_if.constprop.0 (профиль P=50, vectorize включён -fprofile-use) ===")
        ASM.append(objdump_func(exes["pgo_vec"], "sum_if.constprop.0", 34))
        ASM.append("=== F: PGO, sum_if.constprop.0 (профиль P=50, -fno-tree-vectorize после -fprofile-use) ===")
        ASM.append(objdump_func(exes["pgo_novec"], "sum_if.constprop.0", 24))
        ASM.append("=== F: PGO, sum_if.constprop.0 (нерепрезентативный профиль P=0, -fno-tree-vectorize) ===")
        ASM.append(objdump_func(exes["pgo_novec_unrep"], "sum_if.constprop.0", 24))
    base_chk = {r["P"]: r["checksum"] for r in rows if r["version"] == "base"}
    for r in rows:
        if r["checksum"] != base_chk[r["P"]]:
            raise RuntimeError(f"PGO: контрольная сумма не совпала: {r}")
    save_csv("pgo.csv", ["version", "train_P", "order", "P", "ns_per_el",
                         "checksum"], rows)


def clean_func(text, fn, limit):
    m = re.search(r"^(" + re.escape(fn) +
                  r"(?:\.(?:constprop|isra)\.\d+)?):\s*$", text, re.M)
    if not m:
        return f"{fn}: не найдена"
    actual = m.group(1)
    out = [actual + ":"]
    for line in text[m.end():].splitlines():
        if re.match(r"^\s*\.size\s+" + re.escape(actual) + r"\b", line):
            break
        if re.match(r"^\s*\.def\s+", line):
            break
        s = line.strip()
        if not s or s.startswith("."):
            if re.match(r"^\.L\d+:$", s):
                out.append(s)
            continue
        out.append(line.rstrip())
        if len(out) >= limit:
            break
    return "\n".join(out)


def add_asm(title, source, flags, funcs, note=None):
    with tempfile.TemporaryDirectory() as td:
        s = Path(td) / "x.s"
        subprocess.run(["gcc", *flags, "-S", str(SRC / source), "-o", str(s)],
                       check=True)
        text = s.read_text(encoding="utf-8", errors="replace")
    ASM.append(f"=== {title} ===")
    if note:
        ASM.append(note)
    for fn, limit in funcs:
        ASM.append(clean_func(text, fn, limit))


def collect_asm():
    add_asm("A: branchy, sum_if (jcc)", "part_a.c", BRANCHY, [("sum_if", 22)])
    add_asm("A: обычная сборка, sum_if / sum_ternary / sum_arith (cmov)",
            "part_a.c", BASE,
            [("sum_if", 22), ("sum_ternary", 20), ("sum_arith", 20)])
    add_asm("B: branchy-сборка (jcc)", "part_b.c", BRANCHY,
            [("absdiff_branchy", 10), ("relu_branchy", 8), ("max_branchy", 8)])
    add_asm("B: обычная сборка (cmov и маска)", "part_b.c", BASE,
            [("absdiff_branchy", 10), ("absdiff_mask", 10),
             ("relu_mask", 7), ("max_mask", 7),
             ("add_if", 10), ("add_goto", 12),
             ("add_safe_branchless", 14)])
    add_asm("C: ascii, zero_if/zero_arith", "part_c.c", BASE,
            [("ascii_compare", 18), ("ascii_table", 14),
             ("zero_if", 20), ("zero_arith", 20)])
    add_asm("D: lower_bound", "part_d.c", BASE,
            [("lb_branchy", 24), ("lb_branchless", 22)])
    add_asm("E: switch и косвенный вызов", "part_e.c", EALIGN,
            [("switch_dispatch", 18), ("ptr_dispatch", 14), ("f3", 5)])


def main():
    RES.mkdir(exist_ok=True)
    part_a()
    part_b()
    part_c()
    part_d()
    part_e()
    pgo()
    collect_asm()
    ASM.extend(COLD)
    (RES / "asm.txt").write_text("\n\n".join(ASM) + "\n", encoding="utf-8")
    print("asm.txt: собран")


if __name__ == "__main__":
    main()
