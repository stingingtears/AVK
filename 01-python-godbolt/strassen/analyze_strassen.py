"""Медианы и maxdiff из strassen.csv + сводка threshold-sweep."""
import csv
import statistics
from collections import defaultdict

rows = list(csv.DictReader(open("strassen.csv")))
data = defaultdict(list)
diffs = {}
for r in rows:
    data[(r["method"], int(r["n"]))].append(float(r["seconds"]))
    diffs[(r["method"], int(r["n"]))] = r["maxdiff"]

ns = sorted({int(r["n"]) for r in rows})
print("| n | naive, с | strassen, с | ускорение | naive GFLOPS | strassen GFLOPS | maxdiff |")
print("|---|---|---|---|---|---|---|")
for n in ns:
    tn = statistics.median(data[("naive", n)])
    ts = statistics.median(data[("strassen", n)])
    print(f"| {n} | {tn:.6f} | {ts:.6f} | {tn/ts:.2f}x | "
          f"{2*n**3/tn/1e9:.3f} | {2*n**3/ts/1e9:.3f} | {diffs[('strassen', n)]} |")
