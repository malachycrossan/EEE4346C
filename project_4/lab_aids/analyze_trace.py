#!/usr/bin/env python3
"""Project 4 Part 2 - Prime+Probe detection from cache-way ownership traces.

Usage:  python analyze_trace.py traceA.dat [traceB.dat ...]
Each row: timestamp core0 core1 core2 core3 [setid]   (whitespace or comma separated)
Outputs, per trace: a summary printed to the terminal, and <trace>_ways.png / <trace>_attack.png.
"""
import sys, re
import numpy as np
import matplotlib; matplotlib.use("Agg")
import matplotlib.pyplot as plt

WAYS = 8

def load(path):
    rows = []
    for line in open(path):
        nums = re.findall(r"-?\d+", line)
        if len(nums) >= 5:
            rows.append([int(n) for n in nums[:5]])
    a = np.array(rows, dtype=np.int64)
    return a[:, 0], a[:, 1:5]          # timestamps, ways[core]

def analyze(path, win=None):
    t, w = load(path)
    n = len(t)
    print(f"\n=== {path}: {n} samples, t = {t[0]} .. {t[-1]} cycles")
    active = [c for c in range(4) if w[:, c].max() > 0]
    print("cores that ever own a way in the target set:", active)
    for c in range(4):
        d = np.diff(w[:, c])
        print(f"  core{c}: min={w[:,c].min()} max={w[:,c].max()} mean={w[:,c].mean():.2f} "
              f"changes={np.count_nonzero(d)}  +1 steps={np.sum(d==1)}  -1 steps={np.sum(d==-1)}")

    # Prime+Probe signature: two cores whose way counts move in OPPOSITE directions by exactly 1,
    # over and over (trojan grabs 1 way from the spy -> '1'; spy re-primes it back on probe).
    best = None
    for i in active:
        for j in active:
            if i >= j: continue
            di, dj = np.diff(w[:, i]), np.diff(w[:, j])
            anti = np.sum(((di == 1) & (dj == -1)) | ((di == -1) & (dj == 1)))
            if best is None or anti > best[2]:
                best = (i, j, anti)
    if not best or best[2] < 4:
        print("VERDICT: no repeated 1-way swap between two cores -> looks BENIGN")
        plot_ways(path, t, w, None)
        return
    i, j, anti = best
    # trojan = the core that only ever holds 0/1 way in this set (it uses a single way); spy = the other
    troj, spy = (i, j) if w[:, i].max() <= w[:, j].max() else (j, i)
    print(f"candidate pair: trojan=core{troj}, spy=core{spy}, anti-correlated 1-way swaps = {anti}")

    dt = np.diff(w[:, troj])
    up = np.where(dt == 1)[0] + 1          # trojan takes a way  -> transmits a '1'
    down = np.where(dt == -1)[0] + 1       # spy probes/re-primes -> way returned
    # attack window = span of swap activity
    swaps = np.sort(np.concatenate([up, down]))
    start, end = t[swaps[0]], t[swaps[-1]]
    # bit period estimate = median spacing between spy re-primes
    gaps = np.diff(t[down]) if len(down) > 1 else np.array([0])
    period = int(np.median(gaps)) if len(gaps) else 0
    total_bits = int(round((end - start) / period)) + 1 if period else len(up)
    print(f"attack window: {start} .. {end} cycles ({end-start} cycles)")
    print(f"'1' bits observed (trojan grabs a way): {len(up)}")
    print(f"median spacing between probes: {period} cycles  -> ~{total_bits} bit slots")
    print("  (bit slots with no eviction are '0's; ones + zeros = bits transmitted)")
    if period:
        slots = np.arange(start, end + period, period)
        bits = ["1" if np.any((t[up] >= s) & (t[up] < s + period)) else "0" for s in slots]
        print("decoded bit string:", "".join(bits))
    print("VERDICT: Prime+Probe covert channel LIKELY")
    plot_ways(path, t, w, (troj, spy, start, end, up))

def plot_ways(path, t, w, att):
    stem = re.sub(r"\.\w+$", "", path)
    fig, ax = plt.subplots(4, 1, figsize=(12, 8), sharex=True)
    for c in range(4):
        ax[c].step(t, w[:, c], where="post", lw=0.8)
        ax[c].set_ylabel(f"core{c}\nways"); ax[c].set_ylim(-0.5, WAYS + 0.5)
        if att: ax[c].axvspan(att[2], att[3], color="red", alpha=0.08)
    ax[-1].set_xlabel("timestamp (cycles)")
    fig.suptitle(f"{path}: cache ways owned per core (target set)" + (" - shaded = attack window" if att else ""))
    fig.tight_layout(); fig.savefig(stem + "_ways.png", dpi=150); plt.close(fig)
    if att:
        troj, spy, s, e, up = att
        m = (t >= s) & (t <= e)
        fig, ax = plt.subplots(figsize=(12, 4))
        ax.step(t[m], w[m, spy], where="post", label=f"spy (core{spy})")
        ax.step(t[m], w[m, troj], where="post", label=f"trojan (core{troj})")
        ax.plot(t[up], w[up, troj], "rv", ms=5, label=f"'1' sent ({len(up)})")
        ax.set_xlabel("timestamp (cycles)"); ax.set_ylabel("ways owned"); ax.legend()
        ax.set_title(f"{path}: Prime+Probe activity (zoom on attack window)")
        fig.tight_layout(); fig.savefig(stem + "_attack.png", dpi=150); plt.close(fig)
    print("plots written:", stem + "_ways.png", "and", stem + "_attack.png" if att else "")

if __name__ == "__main__":
    for p in sys.argv[1:]:
        analyze(p)
