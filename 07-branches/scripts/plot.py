#!/usr/bin/env python3
"""Три SVG-графика задания 7 без внешних библиотек."""

import csv
import html
import math
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RES = ROOT / "results"
COLORS = ["#d62728", "#1f77b4", "#2ca02c", "#9467bd", "#ff7f0e"]


def load(name):
    with (RES / name).open(encoding="utf-8") as f:
        return list(csv.DictReader(f))


def esc(s):
    return html.escape(str(s), quote=True)


def nice_ticks(vmax, target=6):
    if vmax <= 0:
        return [0.0, 1.0]
    raw = vmax / target
    mag = 10 ** math.floor(math.log10(raw))
    for m in (1, 2, 2.5, 5, 10):
        step = m * mag
        if step >= raw:
            break
    top = math.ceil(vmax / step) * step
    ticks = []
    v = 0.0
    while v <= top + step * 1e-9:
        ticks.append(round(v, 10))
        v += step
    return ticks


def fmt_tick(v):
    if abs(v - round(v)) < 1e-9:
        return str(int(round(v)))
    return f"{v:.1f}" if abs(v * 10 - round(v * 10)) < 1e-9 else f"{v:.2f}"


def legend_layout(entries, x0, x1, y0, row_h=20):
    items, x, y = [], x0, y0
    for e in entries:
        w = 26 + 7.0 * len(e["name"]) + 16
        if x + w > x1:
            x = x0
            y += row_h
        items.append((x, y, e))
        x += w
    return items, y - y0 + row_h


def legend_svg(items):
    out = []
    for x, y, e in items:
        if e.get("type", "line") == "line":
            out.append(f'<line x1="{x}" y1="{y}" x2="{x + 18}" y2="{y}" '
                       f'stroke="{e["color"]}" stroke-width="2.6"'
                       + (' stroke-dasharray="6,4"' if e.get("dash") else "") + '/>')
            if e.get("marker"):
                out.append(f'<circle cx="{x + 9}" cy="{y}" r="3.2" fill="{e["color"]}"/>')
        else:
            out.append(f'<rect x="{x}" y="{y - 7}" width="15" height="14" '
                       f'fill="{e["color"]}" rx="1"/>')
        out.append(f'<text x="{x + 23}" y="{y + 4}" font-size="12.5">{esc(e["name"])}</text>')
    return "\n".join(out)


def svg_doc(w, h, body):
    return (f'<?xml version="1.0" encoding="UTF-8"?>\n'
            f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}" '
            f'viewBox="0 0 {w} {h}" style="font-family: \'Segoe UI\', Arial, sans-serif; '
            f'font-size: 12.5px; fill: #1f2328">\n'
            f'<rect width="{w}" height="{h}" fill="#ffffff"/>\n'
            + "\n".join(body) + "\n</svg>\n")


def line_chart(filename, title, xlabel, ylabel, series, x0, x1, xticks,
               x_tick_labels=None, w=940, h=520):
    left, right, bottom = 78, 28, 62
    entries = [{"name": s["name"], "color": s["color"], "dash": s.get("dash", False),
                "marker": True, "type": "line"} for s in series]
    fitems, lh = legend_layout(entries, left, w - right, 46)
    top = 46 + lh + 26
    pw, ph = w - left - right, h - top - bottom
    ymax = max(y for s in series for _, y in s["pts"])
    ticks = nice_ticks(ymax * 1.03, 6)
    ytop = ticks[-1]

    def X(x):
        return left + (x - x0) / (x1 - x0) * pw

    def Y(y):
        return top + ph - y / ytop * ph

    b = [f'<text x="{w / 2:.1f}" y="26" text-anchor="middle" '
         f'font-size="17" font-weight="600">{esc(title)}</text>']
    b.append(legend_svg(fitems))
    for t in ticks:
        y = Y(t)
        b.append(f'<line x1="{left}" y1="{y:.1f}" x2="{left + pw}" y2="{y:.1f}" '
                 f'stroke="#e5e7eb" stroke-width="1"/>')
        b.append(f'<text x="{left - 9}" y="{y + 4:.1f}" text-anchor="end" '
                 f'font-size="11.5" fill="#4b5563">{fmt_tick(t)}</text>')
    for i, xv in enumerate(xticks):
        x = X(xv)
        label = x_tick_labels[i] if x_tick_labels else fmt_tick(xv)
        b.append(f'<line x1="{x:.1f}" y1="{top + ph}" x2="{x:.1f}" '
                 f'y2="{top + ph + 5}" stroke="#333" stroke-width="1"/>')
        b.append(f'<text x="{x:.1f}" y="{top + ph + 20}" text-anchor="middle" '
                 f'font-size="11.5" fill="#4b5563">{esc(label)}</text>')
    b.append(f'<line x1="{left}" y1="{top + ph}" x2="{left + pw}" y2="{top + ph}" '
             f'stroke="#333" stroke-width="1.3"/>')
    b.append(f'<line x1="{left}" y1="{top}" x2="{left}" y2="{top + ph}" '
             f'stroke="#333" stroke-width="1.3"/>')
    b.append(f'<text x="{left + pw / 2:.1f}" y="{h - 16}" text-anchor="middle" '
             f'font-size="13">{esc(xlabel)}</text>')
    b.append(f'<text x="20" y="{top + ph / 2:.1f}" text-anchor="middle" '
             f'transform="rotate(-90 20 {top + ph / 2:.1f})" font-size="13">'
             f'{esc(ylabel)}</text>')
    for s in series:
        pts = " ".join(f"{X(x):.1f},{Y(y):.1f}" for x, y in s["pts"])
        dash = ' stroke-dasharray="7,4"' if s.get("dash") else ""
        b.append(f'<polyline points="{pts}" fill="none" stroke="{s["color"]}" '
                 f'stroke-width="2.3" stroke-linejoin="round" stroke-linecap="round"{dash}/>')
        for x, y in s["pts"]:
            b.append(f'<circle cx="{X(x):.1f}" cy="{Y(y):.1f}" r="2.8" '
                     f'fill="{s["color"]}"/>')
    (RES / filename).write_text(svg_doc(w, h, b), encoding="utf-8")
    print("plot:", filename)


def branch_time():
    rows = load("part_a.csv")

    def ser(impl, order):
        pts = sorted((int(r["P"]), float(r["ns_per_el"])) for r in rows
                     if r["impl"] == impl and r["order"] == order)
        return pts

    series = [
        {"name": "if (ветка), random", "color": COLORS[0], "pts": ser("if", "random")},
        {"name": "if (ветка), sorted", "color": COLORS[0], "pts": ser("if", "sorted"),
         "dash": True},
        {"name": "ternary (cmov), random", "color": COLORS[1], "pts": ser("ternary", "random")},
        {"name": "arith, random", "color": COLORS[2], "pts": ser("arith", "random")},
        {"name": "all (без условия)", "color": COLORS[3], "pts": ser("all", "random")},
    ]
    line_chart("branch-time.svg", "Часть A: сумма элементов меньше порога P",
               "порог P", "нс на элемент", series, 0, 100,
               list(range(0, 101, 10)))


def small_branches():
    rows = load("part_b.csv")
    funcs = [("absdiff", "absdiff(x, y)"), ("relu", "relu(x)"),
             ("max", "max(x, y)")]
    dss = ["random", "fixed", "alternating"]
    impls = [("branchy", "branchy (jcc)", COLORS[0]),
             ("ternary", "ternary (cmov)", COLORS[1]),
             ("mask", "mask / арифметика", COLORS[2])]
    vals = {(f, im, ds): float(r["ns_per_call"]) for r in rows
            if r["func"] in ("absdiff", "relu", "max")
            for f in [r["func"]] for im in [r["impl"]] for ds in [r["dataset"]]}
    w, h = 1020, 470
    left, right, top, bottom, gap = 72, 24, 92, 62, 24
    pw = (w - left - right - 2 * gap) / 3
    ph = h - top - bottom
    ymax = max(vals.values()) * 1.04
    ticks = nice_ticks(ymax, 6)
    ytop = ticks[-1]

    def Y(v):
        return top + ph - v / ytop * ph

    b = [f'<text x="{w / 2:.1f}" y="26" text-anchor="middle" font-size="17" '
         f'font-weight="600">Часть B: маленькие функции, нс на вызов</text>']
    entries = [{"name": nm, "color": col, "type": "bar"} for _, nm, col in impls]
    fitems, lh = legend_layout(entries, left, w - right, 50)
    b.append(legend_svg(fitems))
    for i, t in enumerate(ticks):
        y = Y(t)
        b.append(f'<line x1="{left}" y1="{y:.1f}" x2="{w - right}" y2="{y:.1f}" '
                 f'stroke="#e5e7eb" stroke-width="1"/>')
        b.append(f'<text x="{left - 9}" y="{y + 4:.1f}" text-anchor="end" '
                 f'font-size="11.5" fill="#4b5563">{fmt_tick(t)}</text>')
    b.append(f'<line x1="{left}" y1="{top + ph}" x2="{w - right}" y2="{top + ph}" '
             f'stroke="#333" stroke-width="1.3"/>')
    b.append(f'<line x1="{left}" y1="{top}" x2="{left}" y2="{top + ph}" '
             f'stroke="#333" stroke-width="1.3"/>')
    b.append(f'<text x="20" y="{top + ph / 2:.1f}" text-anchor="middle" '
             f'transform="rotate(-90 20 {top + ph / 2:.1f})" font-size="13">'
             f'нс на вызов</text>')
    for pi, (fkey, ftitle) in enumerate(funcs):
        x0 = left + pi * (pw + gap)
        b.append(f'<text x="{x0 + pw / 2:.1f}" y="{top - 10}" text-anchor="middle" '
                 f'font-size="13.5" font-weight="600">{esc(ftitle)}</text>')
        if pi:
            b.append(f'<line x1="{x0 - gap / 2:.1f}" y1="{top}" x2="{x0 - gap / 2:.1f}" '
                     f'y2="{top + ph}" stroke="#d1d5db" stroke-width="1"/>')
        gw = pw / len(dss)
        bw = min(20.0, gw * 0.23)
        for gi, ds in enumerate(dss):
            cx = x0 + (gi + 0.5) * gw
            for bi, (ikey, _, col) in enumerate(impls):
                v = vals[(fkey, ikey, ds)]
                bx = cx + (bi - 1) * (bw + 3) - bw / 2
                by = Y(v)
                b.append(f'<rect x="{bx:.1f}" y="{by:.1f}" width="{bw:.1f}" '
                         f'height="{top + ph - by:.1f}" fill="{col}" rx="1"/>')
                if v >= ytop * 0.06:
                    b.append(f'<text x="{bx + bw / 2:.1f}" y="{by - 3:.1f}" '
                             f'text-anchor="middle" font-size="8.5" fill="#374151">'
                             f'{v:.2f}</text>')
            b.append(f'<text x="{cx:.1f}" y="{top + ph + 19}" text-anchor="middle" '
                     f'font-size="11.5" fill="#4b5563">{esc(ds)}</text>')
    b.append(f'<text x="{left + (w - left - right) / 2:.1f}" y="{h - 14}" '
             f'text-anchor="middle" font-size="13">тип данных</text>')
    (RES / "small-branches.svg").write_text(svg_doc(w, h, b), encoding="utf-8")
    print("plot: small-branches.svg")


def binary_search():
    rows = load("part_d.csv")
    names = [("branchy", "branchy lower_bound", COLORS[0]),
             ("branchless", "branchless", COLORS[1]),
             ("prefetch", "branchless + prefetch", COLORS[2]),
             ("eytzinger", "Eytzinger", COLORS[3]),
             ("eytz_prefetch", "Eytzinger + prefetch", COLORS[4])]
    series = []
    for key, label, col in names:
        pts = sorted((int(r["e"]), float(r["ns_per_query"])) for r in rows
                     if r["version"] == key)
        series.append({"name": label, "color": col, "pts": pts})
    ticks = list(range(10, 25, 2))
    labels = [f"2^{t}" for t in ticks]
    line_chart("binary-search.svg", "Часть D: бинарный поиск, 10^6 запросов",
               "размер массива n (логарифмическая шкала)", "нс на запрос",
               series, 10, 24, ticks, labels)


def main():
    branch_time()
    small_branches()
    binary_search()


if __name__ == "__main__":
    main()
