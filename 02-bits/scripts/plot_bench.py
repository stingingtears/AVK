"""Столбчатая диаграмма по results/bits.csv -> results/bits-bench.png."""
import csv
import os
import statistics

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
N = 1 << 22
LABELS = {
    "O2": "-O2\n(SSE2-векторизация SWAR)",
    "O2-v3": "-O2 -march=x86-64-v3\n(popcnt)",
    "O2-scalar": "-O2 -fno-tree-vectorize\n(скалярный SWAR)",
}
COLORS = {"O2": "#4C72B0", "O2-v3": "#DD8452", "O2-scalar": "#8C8C8C"}


def main():
    rows = list(csv.DictReader(open(os.path.join(ROOT, "results", "bits.csv"),
                                    encoding="utf-8")))
    builds = ["O2", "O2-v3", "O2-scalar"]
    med, lo, hi = {}, {}, {}
    for b in builds:
        launch_medians = []
        for launch in sorted({int(r["launch"]) for r in rows if r["build"] == b}):
            times = [float(r["seconds"]) for r in rows
                     if r["build"] == b and int(r["launch"]) == launch]
            launch_medians.append(statistics.median(times))
        med[b] = statistics.median(launch_medians)
        lo[b] = min(launch_medians)
        hi[b] = max(launch_medians)

    ns = lambda x: x * 1e9 / N
    fig, ax = plt.subplots(figsize=(8, 4.6))
    xs = range(len(builds))
    vals = [ns(med[b]) for b in builds]
    err_lo = [ns(med[b] - lo[b]) for b in builds]
    err_hi = [ns(hi[b] - med[b]) for b in builds]
    bars = ax.bar(xs, vals, color=[COLORS[b] for b in builds], width=0.55)
    ax.errorbar(xs, vals, yerr=[err_lo, err_hi], fmt="none", ecolor="black",
                capsize=6, linewidth=1.2)
    for x, b, v in zip(xs, builds, vals):
        ax.text(x, v + max(err_hi) * 0.15 + 0.05, f"{v:.2f} нс", ha="center",
                va="bottom", fontsize=10)
    ax.set_xticks(list(xs))
    ax.set_xticklabels([LABELS[b] for b in builds], fontsize=9)
    ax.set_ylabel("нс на элемент (меньше — быстрее)")
    ax.set_title("popcount32 на 4 млн элементов: медиана 7 запусков,\n"
                 "усы — минимум и максимум медиан запусков")
    ax.set_ylim(0, max(vals + [v + e for v, e in zip(vals, err_hi)]) * 1.22)
    ax.grid(axis="y", alpha=0.3)
    fig.tight_layout()
    out = os.path.join(ROOT, "results", "bits-bench.png")
    fig.savefig(out, dpi=130)
    print("сохранено:", out)


if __name__ == "__main__":
    main()
