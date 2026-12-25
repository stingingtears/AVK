#!/usr/bin/env python3
"""Замеры задания 6: asm_bench (TSC + QPC) и ilp."""

import csv
import re
import statistics
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RES = ROOT / "results"
N_ASM = 20_000_000
REPS = 5
PAIR_RE = re.compile(r"(\w+)=([^\s]+)")


def run_asm(mode: int, rep: int) -> dict:
    cp = subprocess.run([str(RES / "asm_bench.exe"), str(N_ASM), str(mode)],
                        capture_output=True, text=True, check=True)
    line = cp.stdout.strip().splitlines()[-1]
    row = {"rep": rep, "n": N_ASM}
    for k, v in PAIR_RE.findall(line):
        if k == "mode":
            continue
        row[k] = int(v) if k in ("ticks", "result") else float(v)
    return row


def main() -> None:
    RES.mkdir(exist_ok=True)
    rows = []
    for mode, kind in ((3, "add_lat"), (1, "lat_imul"), (2, "tp_imul")):
        for rep in range(1, REPS + 1):
            row = run_asm(mode, rep)
            row["kind"] = kind
            rows.append(row)
            print(f"{kind} {rep}: {row['tick_per_instr']:.4f} tick/instr, "
                  f"{row['ns_per_instr']:.4f} ns/instr", flush=True)
    fields = ["kind", "rep", "n", "ticks", "seconds", "tick_per_instr",
              "ns_per_instr", "result"]
    with (RES / "asm_bench.csv").open("w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=fields, extrasaction="ignore")
        w.writeheader()
        w.writerows(rows)

    med_tick = {k: statistics.median(r["tick_per_instr"] for r in rows
                                     if r["kind"] == k)
                for k in ("add_lat", "lat_imul", "tp_imul")}
    med_ns = {k: statistics.median(r["ns_per_instr"] for r in rows
                                   if r["kind"] == k)
              for k in ("add_lat", "lat_imul", "tp_imul")}
    add = med_tick["add_lat"]
    print(f"add_lat: {med_tick['add_lat']:.3f} tick, {med_ns['add_lat']:.3f} ns")
    for k in ("lat_imul", "tp_imul"):
        print(f"{k}: {med_tick[k]:.3f} tick, {med_ns[k]:.3f} ns, "
              f"{med_tick[k] / add:.2f} add-cycles")

    ilp_rows = []
    for tag, exe in (("small", "ilp_small.exe"), ("large", "ilp_large.exe")):
        cp = subprocess.run([str(RES / exe)], capture_output=True, text=True,
                            check=True)
        out = cp.stdout
        for line in out.splitlines():
            parts = line.split()
            if (parts and parts[0] in ("sum", "poly")
                    and len(parts) >= 4
                    and parts[1] in ("k1", "k2", "k4", "k8",
                                     "horner", "estrin", "horner4")):
                chk = ""
                for tok in parts[3:]:
                    if tok.startswith("checksum="):
                        chk = tok.split("=", 1)[1].rstrip(",")
                ilp_rows.append({
                    "size": tag, "kind": parts[0], "name": parts[1],
                    "ns_per_el": f"{float(parts[2]):.4f}",
                    "checksum": chk,
                })
        print(f"--- ilp_{tag} ---\n{out}", flush=True)
    with (RES / "ilp.csv").open("w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=["size", "kind", "name",
                                          "ns_per_el", "checksum"])
        w.writeheader()
        w.writerows(ilp_rows)


if __name__ == "__main__":
    main()
