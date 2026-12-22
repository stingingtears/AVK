"""Сводка по python-matmul.csv и python-orders.csv."""
import csv
import statistics

print("=== python-matmul.csv (n=256, ikj) ===")
rows = list(csv.DictReader(open("python-matmul.csv")))
for r in rows:
    print(f"run {r['run']}: {r['seconds']} s, {r['gflops']} GFLOPS")
ts = [float(r["seconds"]) for r in rows]
med = statistics.median(ts)
print(f"median: {med:.3f} s, {2*256**3/med/1e9:.4f} GFLOPS, "
      f"min={min(ts):.3f}, max={max(ts):.3f}, оценка n=1024: {med*64:.0f} s")

print("\n=== python-orders.csv: медианы времени, с ===")
rows = list(csv.DictReader(open("python-orders.csv")))
ns = sorted({int(r["n"]) for r in rows})
ms = ["ijk", "ikj", "jik", "jki", "kij", "kji"]
print("| порядок | " + " | ".join(f"n={n}" for n in ns) + " |")
print("|---|" + "---|" * len(ns))
for m in ms:
    cells = []
    for n in ns:
        vals = [float(r["seconds"]) for r in rows if r["method"] == m and int(r["n"]) == n]
        cells.append(f"{statistics.median(vals):.4f}")
    print(f"| {m} | " + " | ".join(cells) + " |")
