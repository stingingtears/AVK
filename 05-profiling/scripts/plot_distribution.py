#!/usr/bin/env python3
"""Сводка и SVG-график распределения времени для задания 5."""

import csv
import html
import statistics
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RESULTS = ROOT / "results"
SRC = RESULTS / "baseline_final_runs.csv"
OUT_SVG = RESULTS / "distribution.svg"
OUT_CSV = RESULTS / "distribution_summary.csv"

LABELS = {
    "v1_precision": "baseline (v1)",
    "v6_stats": "финал (v6)",
}


def load() -> dict:
    data = {}
    with SRC.open(encoding="utf-8") as f:
        for row in csv.DictReader(f):
            data.setdefault(row["version"], []).append(float(row["seconds"]))
    return data


def stats(xs):
    xs = sorted(xs)
    q1, _, q3 = statistics.quantiles(xs, n=4, method="inclusive")
    return {
        "n": len(xs),
        "min": xs[0],
        "q1": q1,
        "median": statistics.median(xs),
        "q3": q3,
        "max": xs[-1],
        "mean": statistics.mean(xs),
        "stdev": statistics.stdev(xs),
        "cv": statistics.stdev(xs) / statistics.mean(xs),
        "iqr": q3 - q1,
    }


def make_svg(data: dict, sums: dict) -> str:
    W, H = 860, 440
    parts = [
        f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" '
        f'viewBox="0 0 {W} {H}" font-family="Segoe UI, Arial, sans-serif">',
        '<rect width="100%" height="100%" fill="#ffffff"/>',
        '<text x="430" y="28" text-anchor="middle" font-size="18" '
        'font-weight="600" fill="#1f2937">heat --n 2048 --steps 200: время 10 запусков</text>',
    ]
    panels = [
        ("v1_precision", 60, 400, "#2563eb"),
        ("v6_stats", 500, 830, "#059669"),
    ]
    jitter = [-18, 14, -10, 20, -4, 8, -15, 4, 17, -7]
    for ver, x0, x1, color in panels:
        xs = data[ver]
        s = sums[ver]
        top, bottom = 62, 358
        ymin, ymax = s["min"] * 0.94, s["max"] * 1.04
        if ymax - ymin < 1e-9:
            ymin, ymax = ymin - 0.1, ymax + 0.1

        def yp(v):
            return bottom - (v - ymin) / (ymax - ymin) * (bottom - top)

        cx = (x0 + x1) / 2
        parts.append(
            f'<text x="{cx}" y="52" text-anchor="middle" font-size="15" '
            f'font-weight="600" fill="#111827">{html.escape(LABELS[ver])}</text>'
        )
        # y-axis grid/ticks
        for k in range(5):
            val = ymin + (ymax - ymin) * k / 4
            y = yp(val)
            parts.append(
                f'<line x1="{x0}" y1="{y:.1f}" x2="{x1}" y2="{y:.1f}" '
                f'stroke="#e5e7eb" stroke-width="1"/>'
            )
            parts.append(
                f'<text x="{x0 - 8}" y="{y + 4:.1f}" text-anchor="end" '
                f'font-size="11" fill="#4b5563">{val:.3g}</text>'
            )
        parts.append(
            f'<line x1="{x0}" y1="{top}" x2="{x0}" y2="{bottom}" stroke="#6b7280"/>'
        )
        parts.append(
            f'<line x1="{x0}" y1="{bottom}" x2="{x1}" y2="{bottom}" stroke="#6b7280"/>'
        )
        parts.append(
            f'<text x="18" y="{(top + bottom) / 2:.0f}" font-size="12" fill="#374151" '
            f'transform="rotate(-90 18 {(top + bottom) / 2:.0f})" '
            f'text-anchor="middle">время, с</text>'
        )
        # box
        boxw = 34
        parts.append(
            f'<rect x="{cx - boxw / 2:.1f}" y="{yp(s["q3"]):.1f}" width="{boxw}" '
            f'height="{max(1.0, yp(s["q1"]) - yp(s["q3"])):.1f}" '
            f'fill="{color}" fill-opacity="0.16" stroke="{color}" stroke-width="1.5"/>'
        )
        # whiskers
        for val in (s["min"], s["max"]):
            parts.append(
                f'<line x1="{cx:.1f}" y1="{yp(val):.1f}" x2="{cx:.1f}" '
                f'y2="{yp(s["median"]):.1f}" stroke="{color}" stroke-width="1.5"/>'
            )
            parts.append(
                f'<line x1="{cx - 12:.1f}" y1="{yp(val):.1f}" x2="{cx + 12:.1f}" '
                f'y2="{yp(val):.1f}" stroke="{color}" stroke-width="1.5"/>'
            )
        # median
        parts.append(
            f'<line x1="{cx - boxw / 2 - 6:.1f}" y1="{yp(s["median"]):.1f}" '
            f'x2="{cx + boxw / 2 + 6:.1f}" y2="{yp(s["median"]):.1f}" '
            f'stroke="#b91c1c" stroke-width="2.5"/>'
        )
        # points
        for i, v in enumerate(xs):
            px = cx + jitter[i % len(jitter)] * 1.9
            parts.append(
                f'<circle cx="{px:.1f}" cy="{yp(v):.1f}" r="3.8" '
                f'fill="{color}" fill-opacity="0.75" stroke="#ffffff" stroke-width="0.8"/>'
            )
        # annotation
        parts.append(
            f'<text x="{cx:.1f}" y="382" text-anchor="middle" font-size="12" '
            f'fill="#111827">медиана {s["median"]:.3f} с, IQR {s["iqr"]:.3f} с, '
            f'CV {s["cv"] * 100:.2f}%</text>'
        )
        parts.append(
            f'<text x="{cx:.1f}" y="400" text-anchor="middle" font-size="11" '
            f'fill="#4b5563">min {s["min"]:.3f}, max {s["max"]:.3f} с, n = {s["n"]}</text>'
        )
    parts.append(
        '<text x="430" y="428" text-anchor="middle" font-size="10.5" fill="#6b7280">'
        "точки — отдельные запуски, порядок baseline/финал чередовался (AB, BA, ...)</text>"
    )
    parts.append("</svg>")
    return "\n".join(parts) + "\n"


def main() -> None:
    data = load()
    sums = {ver: stats(xs) for ver, xs in data.items()}
    fields = ["version", "n", "min", "q1", "median", "q3", "max", "iqr", "mean", "stdev", "cv"]
    with OUT_CSV.open("w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=fields)
        w.writeheader()
        for ver in ("v1_precision", "v6_stats"):
            s = sums[ver]
            row = {"version": ver}
            row.update({k: (f"{s[k]:.4f}" if isinstance(s[k], float) else s[k]) for k in fields[1:]})
            w.writerow(row)
    OUT_SVG.write_text(make_svg(data, sums), encoding="utf-8")
    for ver in ("v1_precision", "v6_stats"):
        s = sums[ver]
        print(
            f"{ver}: n={s['n']} min={s['min']:.3f} q1={s['q1']:.3f} "
            f"median={s['median']:.3f} q3={s['q3']:.3f} max={s['max']:.3f} "
            f"IQR={s['iqr']:.3f} CV={s['cv']:.4f}"
        )


if __name__ == "__main__":
    main()
