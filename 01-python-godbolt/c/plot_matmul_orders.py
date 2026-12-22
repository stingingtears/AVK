"""Логарифмический график времени от размера для шести порядков.

Код из задания; добавлены только необязательные аргументы командной строки
(входной CSV и имя PNG), по умолчанию — matmul.csv и matmul-orders.png.
"""
import csv
import statistics
import sys

import matplotlib.pyplot as plt

src = sys.argv[1] if len(sys.argv) > 1 else "matmul.csv"
dst = sys.argv[2] if len(sys.argv) > 2 else "matmul-orders.png"
title = sys.argv[3] if len(sys.argv) > 3 else "Умножение матриц: шесть порядков циклов"

data = {}
with open(src) as f:
    for row in csv.DictReader(f):
        key = (row["method"], int(row["n"]))
        data.setdefault(key, []).append(float(row["seconds"]))

methods = ["ijk", "ikj", "jik", "jki", "kij", "kji"]
colors  = ["#0072B2", "#E69F00", "#009E73", "#D55E00", "#CC79A7", "#56B4E9"]
markers = ["o", "s", "^", "D", "v", "P"]

for method, color, marker in zip(methods, colors, markers):
    ns = sorted(n for (m, n) in data if m == method)
    med = [statistics.median(data[(method, n)]) for n in ns]
    plt.plot(ns, med, marker=marker, color=color, label=method)

plt.xscale("log")
plt.yscale("log")
plt.xlabel("размер матрицы n")
plt.ylabel("медиана времени, с")
plt.title(title)
plt.legend()
plt.grid(True, which="both")
plt.tight_layout()
plt.savefig(dst, dpi=150)
