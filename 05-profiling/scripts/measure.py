#!/usr/bin/env python3
"""Замеры heat для задания 5.

Запускает готовые exe из results/ и пишет сырые времена в CSV.
Режимы:
    stage - версии v0..v7 (2048x200), 3 запуска (v0 и v2 - 2 запуска)
    pair  - чередование baseline (v1) и final (v6), 10 пар
"""

import argparse
import csv
import os
import statistics
import subprocess
import sys
import time
from datetime import datetime
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RESULTS = ROOT / "results"
TMP_OUT = RESULTS / "_measure_out.txt"

N = 2048
STEPS = 200


def run_once(exe: Path) -> float:
    t0 = time.perf_counter()
    cp = subprocess.run(
        [str(exe), "--n", str(N), "--steps", str(STEPS), "--out", str(TMP_OUT)],
        stdout=subprocess.DEVNULL,
        stderr=subprocess.PIPE,
        check=False,
    )
    dt = time.perf_counter() - t0
    if cp.returncode != 0:
        raise RuntimeError(f"{exe} завершился с кодом {cp.returncode}: {cp.stderr!r}")
    return dt


def append_row(path: Path, row: dict, write_header: bool) -> None:
    with path.open("a", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(row.keys()))
        if write_header:
            w.writeheader()
        w.writerow(row)
        f.flush()


def stage() -> None:
    path = RESULTS / "stage_runs.csv"
    if path.exists():
        path.unlink()
    plan = [
        ("v0_orig", 2),
        ("v2_swap", 2),
        ("v3_row_step", 3),
        ("v4_alpha", 3),
        ("v5_restrict", 3),
        ("v6_stats", 3),
        ("v7_coeff4", 3),
    ]
    first = True
    for ver, count in plan:
        exe = RESULTS / f"heat_{ver}.exe"
        for r in range(1, count + 1):
            dt = run_once(exe)
            row = {
                "version": ver,
                "run": r,
                "order": f"stage-{r}",
                "started": datetime.now().isoformat(timespec="seconds"),
                "seconds": f"{dt:.4f}",
                "n": N,
                "steps": STEPS,
            }
            append_row(path, row, first)
            first = False
            print(f"{ver} run {r}: {dt:.3f} s", flush=True)
            time.sleep(0.5)
    summarize_stage(path)


def summarize_stage(path: Path) -> None:
    data = {}
    with path.open(encoding="utf-8") as f:
        for row in csv.DictReader(f):
            data.setdefault(row["version"], []).append(float(row["seconds"]))
    for ver, vals in data.items():
        vals.sort()
        print(
            f"{ver:12s} n={len(vals)} min={vals[0]:.3f} "
            f"median={statistics.median(vals):.3f} max={vals[-1]:.3f}",
            flush=True,
        )


def pair() -> None:
    path = RESULTS / "baseline_final_runs.csv"
    if path.exists():
        path.unlink()
    # Прогрев: первый запуск свежесобранного exe на Windows может попасть
    # под проверку антивируса и не отражает установившееся время.
    warm = run_once(RESULTS / "heat_v1_precision.exe")
    print(f"warmup v1_precision: {warm:.3f} s (в CSV не входит)", flush=True)
    first = True
    for p in range(1, 11):
        # Чередуем порядок A/B, чтобы дрейф частоты и фона не достался одной версии.
        order = ["v1_precision", "v6_stats"] if p % 2 == 1 else ["v6_stats", "v1_precision"]
        for pos, ver in enumerate(order, 1):
            dt = run_once(RESULTS / f"heat_{ver}.exe")
            row = {
                "pair": p,
                "pos": pos,
                "order": "AB" if p % 2 == 1 else "BA",
                "version": ver,
                "run": p,
                "started": datetime.now().isoformat(timespec="seconds"),
                "seconds": f"{dt:.4f}",
                "n": N,
                "steps": STEPS,
            }
            append_row(path, row, first)
            first = False
            print(f"pair {p} {row['order']} {ver}: {dt:.3f} s", flush=True)
            time.sleep(0.5)
    vals = {"v1_precision": [], "v6_stats": []}
    with path.open(encoding="utf-8") as f:
        for row in csv.DictReader(f):
            vals[row["version"]].append(float(row["seconds"]))
    for ver, xs in vals.items():
        xs.sort()
        med = statistics.median(xs)
        q1, _, q3 = statistics.quantiles(xs, n=4, method="inclusive") if len(xs) > 1 else (xs[0], xs[0], xs[0])
        cv = statistics.stdev(xs) / statistics.mean(xs)
        print(
            f"{ver:12s} n={len(xs)} min={xs[0]:.3f} q1={q1:.3f} "
            f"median={med:.3f} q3={q3:.3f} max={xs[-1]:.3f} cv={cv:.4f}",
            flush=True,
        )


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("mode", choices=["stage", "pair"])
    args = ap.parse_args()
    RESULTS.mkdir(exist_ok=True)
    if args.mode == "stage":
        stage()
        # v1 отдельно не гоняем: его десять замеров берутся из pair().
    else:
        pair()


if __name__ == "__main__":
    main()
