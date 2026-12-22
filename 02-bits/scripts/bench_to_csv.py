"""Разбор results/raw_*.txt в results/bits.csv и сводка медиан.

Запуск из каталога 02-bits:
    python scripts/bench_to_csv.py
"""
import csv
import glob
import os
import re
import statistics

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RUN_RE = re.compile(r"run (\d+): ([\d.]+) s, sum (\d+)")
BUILDS = [
    ("O2", "raw_O2_run*.txt", "-O2"),
    ("O2-v3", "raw_v3_run*.txt", "-O2 -march=x86-64-v3"),
    ("O2-scalar", "raw_scalar_run*.txt", "-O2 -fno-tree-vectorize"),
]


def main():
    rows = []
    medians = {}
    for build, pattern, flags in BUILDS:
        files = sorted(glob.glob(os.path.join(ROOT, "results", pattern)))
        for path in files:
            launch = int(re.search(r"run(\d+)\.txt$", path).group(1))
            times = []
            for line in open(path, encoding="utf-8"):
                m = RUN_RE.search(line)
                if m:
                    r, sec, total = int(m.group(1)), float(m.group(2)), int(m.group(3))
                    rows.append({"build": build, "flags": flags, "launch": launch,
                                 "run": r, "seconds": f"{sec:.6f}", "sum": total})
                    times.append(sec)
            medians.setdefault(build, []).append((launch, statistics.median(times),
                                                  min(times), max(times), len(times)))

    out = os.path.join(ROOT, "results", "bits.csv")
    with open(out, "w", encoding="utf-8", newline="") as f:
        w = csv.DictWriter(f, fieldnames=["build", "flags", "launch", "run",
                                          "seconds", "sum"])
        w.writeheader()
        w.writerows(rows)
    print("записано:", out, "строк:", len(rows))

    lines = []
    N = 1 << 22
    summary = {}
    print(f"{'сборка':<10} {'запуск':>6} {'медиана, с':>12} {'мин, с':>10} "
          f"{'макс, с':>10} {'нс/эл':>8}")
    for build, _, flags in BUILDS:
        ms = medians[build]
        for launch, med, mn, mx, cnt in sorted(ms):
            print(f"{build:<10} {launch:>6} {med:>12.6f} {mn:>10.6f} "
                  f"{mx:>10.6f} {med * 1e9 / N:>8.2f}")
        med_of_med = statistics.median([m[1] for m in ms])
        all_times = [r["seconds"] for r in rows if r["build"] == build]
        all_times = [float(x) for x in all_times]
        summary[build] = (med_of_med, min(all_times), max(all_times))
        lines.append(f"{build} ({flags}): медиана медиан {med_of_med:.6f} с, "
                     f"мин {min(all_times):.6f}, макс {max(all_times):.6f}, "
                     f"{med_of_med * 1e9 / N:.2f} нс/элемент, "
                     f"медианы запусков {[round(m[1], 6) for m in sorted(ms)]}")

    base = summary["O2"][0]
    for build, _, flags in BUILDS:
        med_of_med, _, _ = summary[build]
        ms = sorted(m[1] for m in medians[build])
        lines.append(
            f"{build} ({flags}): медиана медиан {med_of_med:.6f} с "
            f"({med_of_med * 1e9 / N:.2f} нс/элемент), "
            f"медианы запусков от {ms[0]:.6f} до {ms[-1]:.6f} с, "
            f"ускорение к -O2 = {base / med_of_med:.2f}x, "
            f"запусков: {len(ms)}")
    lines.append(f"v3 быстрее скалярного SWAR в "
                 f"{summary['O2-scalar'][0] / summary['O2-v3'][0]:.2f}x")
    text = "\n".join(lines) + "\n"
    with open(os.path.join(ROOT, "results", "bench-summary.txt"), "w",
              encoding="utf-8", newline="\n") as f:
        f.write(text)
    print("\n" + text)


if __name__ == "__main__":
    main()
