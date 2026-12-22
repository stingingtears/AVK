"""Дополнительный опыт к вопросу 4: шесть порядков циклов в чистом Python.

Обвязка bench.py меряет только одну реализацию, поэтому здесь отдельный
небольшой замер (n = 64/96/128, три запуска, медиана), чтобы проверить,
видна ли в Python та же разница между порядками, что и в C.
"""
import csv
import random
import statistics
import time


def zero(n):
    return [[0.0] * n for _ in range(n)]


def mul_ijk(a, b, c):
    n = len(a)
    for i in range(n):
        for j in range(n):
            s = 0.0
            for k in range(n):
                s += a[i][k] * b[k][j]
            c[i][j] = s


def mul_ikj(a, b, c):
    n = len(a)
    for i in range(n):
        ci = c[i]
        ai = a[i]
        for k in range(n):
            aik = ai[k]
            bk = b[k]
            for j in range(n):
                ci[j] += aik * bk[j]


def mul_jik(a, b, c):
    n = len(a)
    for j in range(n):
        for i in range(n):
            ai = a[i]
            s = 0.0
            for k in range(n):
                s += ai[k] * b[k][j]
            c[i][j] = s


def mul_jki(a, b, c):
    n = len(a)
    for j in range(n):
        for k in range(n):
            bkj = b[k][j]
            for i in range(n):
                c[i][j] += a[i][k] * bkj


def mul_kij(a, b, c):
    n = len(a)
    for k in range(n):
        bk = b[k]
        for i in range(n):
            aik = a[i][k]
            ci = c[i]
            for j in range(n):
                ci[j] += aik * bk[j]


def mul_kji(a, b, c):
    n = len(a)
    for k in range(n):
        for j in range(n):
            bkj = b[k][j]
            for i in range(n):
                c[i][j] += a[i][k] * bkj


METHODS = [
    ("ijk", mul_ijk), ("ikj", mul_ikj), ("jik", mul_jik),
    ("jki", mul_jki), ("kij", mul_kij), ("kji", mul_kji),
]

runs = 3
sizes = [64, 96, 128]
rows = []
rnd = random.Random(12345)

for n in sizes:
    a = [[rnd.random() for _ in range(n)] for _ in range(n)]
    b = [[rnd.random() for _ in range(n)] for _ in range(n)]
    for name, fn in METHODS:
        for run in range(1, runs + 1):
            c = zero(n)
            t0 = time.perf_counter()
            fn(a, b, c)
            t = time.perf_counter() - t0
            rows.append((n, name, run, t, 2 * n**3 / t / 1e9))
        print(f"n={n} {name}: median {statistics.median(r[3] for r in rows if r[0] == n and r[1] == name):.4f} s")

with open("python-orders.csv", "w", newline="") as f:
    w = csv.writer(f)
    w.writerow(["n", "method", "run", "seconds", "gflops"])
    w.writerows(rows)
