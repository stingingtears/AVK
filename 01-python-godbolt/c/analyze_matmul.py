"""Разбор CSV с шестью порядками: медианы, control, наклоны log-log.

Использование: python analyze_matmul.py [matmul.csv ...]
"""
import csv
import math
import statistics
import sys
from collections import defaultdict

METHODS = ["ijk", "ikj", "jik", "jki", "kij", "kji"]


def load(path):
    data = defaultdict(list)
    controls = defaultdict(set)
    with open(path) as f:
        for row in csv.DictReader(f):
            n = int(row["n"])
            m = row["method"]
            data[(m, n)].append(float(row["seconds"]))
            controls[n].add(row["control"])
    return data, controls


def slope(xs, ys):
    """МНК-наклон прямой log(y) = a + b*log(x)."""
    lx = [math.log(x) for x in xs]
    ly = [math.log(y) for y in ys]
    mx = sum(lx) / len(lx)
    my = sum(ly) / len(ly)
    num = sum((x - mx) * (y - my) for x, y in zip(lx, ly))
    den = sum((x - mx) ** 2 for x in lx)
    b = num / den
    a = my - b * mx
    # R^2
    ss_tot = sum((y - my) ** 2 for y in ly)
    ss_res = sum((y - (a + b * x)) ** 2 for x, y in zip(lx, ly))
    return b, 1 - ss_res / ss_tot


def report(path):
    data, controls = load(path)
    ns = sorted({n for (_, n) in data})
    print(f"\n=== {path} ===")
    print("control по размерам (должно быть ровно одно значение на n):")
    for n in ns:
        vals = sorted(controls[n])
        print(f"  n={n}: {'OK' if len(vals) == 1 else 'РАЗНЫЕ!'} -> {', '.join(vals)}")
    print("\nМедиана времени, с:")
    print("| порядок | " + " | ".join(f"n={n}" for n in ns) + " | наклон log-log |")
    print("|---|" + "---|" * len(ns) + "---|")
    for m in METHODS:
        meds = [statistics.median(data[(m, n)]) for n in ns]
        b, r2 = slope(ns, meds)
        cells = " | ".join(f"{v:.6f}" for v in meds)
        print(f"| {m} | {cells} | {b:.3f} (R²={r2:.4f}) |")
    print("\nМедиана GFLOPS (2n³/t):")
    print("| порядок | " + " | ".join(f"n={n}" for n in ns) + " |")
    print("|---|" + "---|" * len(ns))
    for m in METHODS:
        meds = [statistics.median(data[(m, n)]) for n in ns]
        gf = [2 * n**3 / t / 1e9 for n, t in zip(ns, meds)]
        print(f"| {m} | " + " | ".join(f"{v:.3f}" for v in gf) + " |")


for p in sys.argv[1:] or ["matmul.csv"]:
    report(p)
