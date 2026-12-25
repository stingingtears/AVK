#!/usr/bin/env python3
"""Запуск memlat и bandwidth для задания 9, запись CSV."""

import csv
import math
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RES = ROOT / "results"

# Все степени двойки 4 КБ..1 ГБ плюс точки около границ кэшей.
EXPS = range(12, 31)
EXTRA = [48 << 10, 1280 << 10, 12 << 20]
SIZES = sorted({1 << e for e in EXPS} | set(EXTRA))


def main() -> None:
    RES.mkdir(exist_ok=True)
    lat_rows = []
    for size in SIZES:
        cp = subprocess.run([str(RES / "memlat.exe"), str(size)],
                            capture_output=True, text=True, check=True)
        parts = cp.stdout.split()
        row = {"bytes": size, "log2": f"{math.log2(size):.6f}",
               "ns": parts[1], "cycles": parts[2], "freq_ghz": parts[3]}
        lat_rows.append(row)
        print("lat", size, row["ns"], row["cycles"], flush=True)
    with (RES / "memlat.csv").open("w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=["bytes", "log2", "ns", "cycles", "freq_ghz"])
        w.writeheader()
        w.writerows(lat_rows)

    bw_rows = []
    for size in SIZES:
        cp = subprocess.run([str(RES / "bandwidth.exe"), str(size)],
                            capture_output=True, text=True, check=True)
        parts = cp.stdout.split()
        row = {"bytes": size, "log2": f"{math.log2(size):.6f}",
               "read_gbs": parts[1], "write_gbs": parts[2]}
        bw_rows.append(row)
        print("bw", size, row["read_gbs"], row["write_gbs"], flush=True)
    with (RES / "bandwidth.csv").open("w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=["bytes", "log2", "read_gbs", "write_gbs"])
        w.writeheader()
        w.writerows(bw_rows)


if __name__ == "__main__":
    main()
