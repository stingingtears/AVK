#!/usr/bin/env python3
"""Графики latency и bandwidth для задания 9 (чистый SVG, без matplotlib)."""

import csv
import math
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RES = ROOT / "results"


def human(n: int) -> str:
    if n >= 1 << 30:
        return f"{n >> 30}G"
    if n >= 1 << 20:
        return f"{n >> 20}M"
    if n >= 1 << 10:
        return f"{n >> 10}K"
    return str(n)


def esc(s: str) -> str:
    return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")


def chart(series, xvals, title, ylabel, out, y0=0.0, ymax=None):
    W, H = 780, 430
    left, right, top, bottom = 78, 738, 56, 358
    if ymax is None:
        ymax = max(v for _, vals in series for v in vals) * 1.08
    xmin, xmax = min(xvals), max(xvals)

    def xp(x):
        return left + (x - xmin) / (xmax - xmin) * (right - left)

    def yp(y):
        return bottom - (y - y0) / (ymax - y0) * (bottom - top)

    colors = ["#2563eb", "#059669", "#b91c1c", "#7c3aed"]
    p = [
        f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" '
        f'viewBox="0 0 {W} {H}" font-family="Segoe UI, Arial, sans-serif">',
        '<rect width="100%" height="100%" fill="#ffffff"/>',
        f'<text x="{W/2}" y="26" text-anchor="middle" font-size="17" font-weight="600" '
        f'fill="#111827">{esc(title)}</text>',
    ]
    for k in range(6):
        val = y0 + (ymax - y0) * k / 5
        y = yp(val)
        p.append(f'<line x1="{left}" y1="{y:.1f}" x2="{right}" y2="{y:.1f}" stroke="#e5e7eb"/>')
        p.append(f'<text x="{left-8}" y="{y+4:.1f}" text-anchor="end" font-size="11" '
                 f'fill="#4b5563">{val:.3g}</text>')
    p.append(f'<line x1="{left}" y1="{top}" x2="{left}" y2="{bottom}" stroke="#6b7280"/>')
    p.append(f'<line x1="{left}" y1="{bottom}" x2="{right}" y2="{bottom}" stroke="#6b7280"/>')
    for e in range(12, 31, 2):
        xx = xp(e)
        p.append(f'<line x1="{xx:.1f}" y1="{bottom}" x2="{xx:.1f}" y2="{bottom+5}" stroke="#6b7280"/>')
        p.append(f'<text x="{xx:.1f}" y="{bottom+20}" text-anchor="middle" font-size="10.5" '
                 f'fill="#374151">{human(1 << e)}</text>')
    p.append(f'<text x="{(left+right)/2}" y="{H-18}" text-anchor="middle" font-size="12" '
             f'fill="#374151">размер массива, байт (log2)</text>')
    p.append(f'<text x="20" y="{(top+bottom)/2}" font-size="12" fill="#374151" '
             f'transform="rotate(-90 20 {(top+bottom)/2})" text-anchor="middle">{esc(ylabel)}</text>')
    for si, (name, vals) in enumerate(series):
        color = colors[si % len(colors)]
        pts = " ".join(f"{xp(x):.1f},{yp(v):.1f}" for x, v in zip(xvals, vals))
        p.append(f'<polyline points="{pts}" fill="none" stroke="{color}" stroke-width="2"/>')
        for x, v in zip(xvals, vals):
            p.append(f'<circle cx="{xp(x):.1f}" cy="{yp(v):.1f}" r="3.2" fill="{color}"/>')
        lx = left + 14 + si * 170
        p.append(f'<line x1="{lx}" y1="{top-18}" x2="{lx+24}" y2="{top-18}" stroke="{color}" stroke-width="2.5"/>')
        p.append(f'<text x="{lx+30}" y="{top-14}" font-size="11.5" fill="#111827">{esc(name)}</text>')
    p.append("</svg>")
    out.write_text("\n".join(p) + "\n", encoding="utf-8")


def main():
    lat = []
    with (RES / "memlat.csv").open(encoding="utf-8") as f:
        for r in csv.DictReader(f):
            lat.append((math.log2(int(r["bytes"])), float(r["ns"])))
    lat.sort()
    xs = [x for x, _ in lat]
    chart([("латентность, нс", [v for _, v in lat])], xs,
          "Случайный обход (pointer chasing): латентность", "нс на обращение",
          RES / "memory-latency.svg")

    bw = []
    with (RES / "bandwidth.csv").open(encoding="utf-8") as f:
        for r in csv.DictReader(f):
            bw.append((math.log2(int(r["bytes"])), float(r["read_gbs"]),
                       float(r["write_gbs"])))
    bw.sort()
    xs = [x for x, _, _ in bw]
    chart([("чтение", [r for _, r, _ in bw]), ("запись", [w for _, _, w in bw])], xs,
          "Пропускная способность памяти (1 поток)", "ГБ/с",
          RES / "memory-bandwidth.svg")


if __name__ == "__main__":
    main()
