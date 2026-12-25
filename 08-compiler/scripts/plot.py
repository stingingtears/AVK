#!/usr/bin/env python3
"""График времени optbench по флагам сборки."""

import csv
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

ROOT = Path(__file__).resolve().parent.parent
RES = ROOT / "results"


def main():
    with (RES / "optbench.csv").open(encoding="utf-8") as f:
        rows = list(csv.DictReader(f))
    labels = [r["flags"] for r in rows]
    values = [float(r["ns_per_el"]) for r in rows]
    colors = ["#9ca3af", "#9ca3af", "#6b7280", "#2563eb", "#16a34a"]

    fig, ax = plt.subplots(figsize=(8.5, 4.8))
    bars = ax.bar(labels, values, color=colors[:len(labels)], width=0.58)
    for b, v in zip(bars, values):
        ax.text(b.get_x() + b.get_width() / 2, v, f"{v:.3f}",
                ha="center", va="bottom", fontsize=10)
    ax.set_title("optbench: сложение двух массивов int32 (N = 10^6)")
    ax.set_xlabel("флаги сборки gcc")
    ax.set_ylabel("время, нс/элемент")
    ax.set_ylim(0, max(values) * 1.18)
    ax.grid(axis="y", alpha=0.3)
    ax.set_axisbelow(True)
    fig.tight_layout()
    fig.savefig(RES / "optbench.svg", format="svg")
    plt.close(fig)
    print("plot: optbench.svg")


if __name__ == "__main__":
    main()
