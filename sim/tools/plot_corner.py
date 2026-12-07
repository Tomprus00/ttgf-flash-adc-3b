"""Plot the paired corner re-run: the same 20 Monte Carlo chips under each condition.
usage: python3 tools/plot_corner.py [data/mc/corner_seed105.txt]
"""
import sys
import numpy as np
import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt

f = sys.argv[1] if len(sys.argv) > 1 else 'data/mc/corner_seed105.txt'
rows = [l.split() for l in open(f) if not l.startswith('#')]
conds = list(dict.fromkeys(r[0] for r in rows))
K = max(int(r[1]) for r in rows) + 1
M = np.full((K, len(conds)), np.nan)
for c, k, o, fl in rows:
    if fl == 'ok': M[int(k), conds.index(c)] = float(o)
TAP = {'1.55': 't3 (middle)\n1.55 V', '1.2125': 't0 (lowest)\n1.21 V', '1.8875': 't6 (highest)\n1.89 V'}
def label(c):
    p, t, v = c.split(','); return f'{p}  {t} °C\n{TAP.get(v, v + " V")}'
LSB = 112.5; worst = int(np.nanargmax(np.abs(M[:, 0])))

fig, (ax, bx) = plt.subplots(1, 2, figsize=(14, 6.2), dpi=105, gridspec_kw={'width_ratios': [3, 1.3]})
x = np.arange(len(conds))
ax.axhspan(-0.25 * LSB, 0.25 * LSB, color='#268bd2', alpha=0.07)
for y, c, ls, lab in ((0.25 * LSB, '#268bd2', '-', 'target ±0.25 LSB (±28 mV)'), (-0.25 * LSB, '#268bd2', '-', None),
                      (0.5 * LSB, '#dc322f', ':', 'INL limit ±0.5 LSB (±56 mV)'), (-0.5 * LSB, '#dc322f', ':', None)):
    ax.axhline(y, color=c, ls=ls, lw=1.5, label=lab)
for k in range(K):
    if k == worst: continue
    ax.plot(x, M[k], '-o', color='#93a1a1', lw=1, ms=3.5, alpha=0.8, label='one virtual chip (19 others)' if k == (1 if worst == 0 else 0) else None)
ax.plot(x, M[worst], '-o', color='#cb4b16', lw=2.5, ms=6, label=f'worst chip (copy {worst})')
for i, v in enumerate(M[worst]):
    if not np.isnan(v): ax.annotate(f'{v:+.1f}', (i, v), textcoords='offset points', xytext=(14, -14), ha='center', color='#cb4b16', fontsize=9)
ax.set_xticks(x); ax.set_xticklabels([label(c) for c in conds], fontsize=8.5)
ax.set_ylim(-62, 62); ax.set_ylabel('comparator offset  [mV]')
ax.set_title('The same 20 Monte Carlo chips (seed 105) under each condition')
ax.legend(fontsize=8, loc='upper left', ncol=2); ax.grid(alpha=0.3)

sd = np.nanstd(M, axis=0, ddof=1)
import re as _re
sig200 = float(_re.search(r'sigma = ([\d.]+)', open('data/mc/summary.txt').read()).group(1))
est = 3 * sig200 * sd / sd[0]        # 200-chip 3sigma scaled by this group's change vs tt/27/middle
bx.bar(x, est, color='#93a1a1', edgecolor='#586e75')
bx.axhline(0.25 * LSB, color='#268bd2', lw=1.5, label='target 28 mV')
for i, v in enumerate(est): bx.text(i, v + 0.6, f'{v:.0f}', ha='center', fontsize=9)
bx.set_xticks(x); bx.set_xticklabels([f'{c.split(",")[0]} {c.split(",")[1]}°\n{TAP.get(c.split(",")[2], "").split(chr(10))[0]}' for c in conds], fontsize=7.5, rotation=0)
bx.set_ylim(0, 40); bx.set_ylabel('estimated 3σ of all chips  [mV]'); bx.set_title('Estimated 3σ per condition\n(200-chip 3σ × spread change of these 20)', fontsize=10)
bx.legend(fontsize=8, loc='upper right'); bx.grid(alpha=0.3, axis='y')
fig.tight_layout(); out = f.replace('.txt', '.png'); fig.savefig(out); print('wrote', out)
