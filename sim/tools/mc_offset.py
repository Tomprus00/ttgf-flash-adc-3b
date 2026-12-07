"""Monte Carlo (local mismatch) offset of the StrongARM comparator slice.

How it works
- Base netlist: sim/tb_comparator_mc.spice (netlisted from xschem/tb_comparator_mc.sch).
  It holds one slice (comparator + 2 buffers + SR latch), inn = 1.55 V fixed,
  inp ramped 1.49 -> 1.61 V over 12 us (1 mV per 100 ns clock), mismatch switched on
  with `.param sw_stat_mismatch=1`.
- This script copies the slice K times into one netlist, so every copy gets its own
  random draws for each transistor (the PDK's `mis_vth` -> delvto and `mis_k` -> mulu0).
  It builds B such netlists with different `.option seed`, giving K*B virtual chips.
- Per copy, ngspice measures the first time q rises (decision flips to "inp > inn").
  Flip edge -> VIN at that edge -> offset = (VIN_flip - 0.5 mV) - 1.55 V.
- It writes data/mc/offsets.txt and data/mc/mc_offset.png (histogram + Gaussian fit +
  3-sigma and LSB limits).

usage: python3 tools/mc_offset.py [--per 20] [--batches 10] [--seed0 100]
"""
import argparse, os, re, subprocess, time
import numpy as np

ap = argparse.ArgumentParser()
ap.add_argument('--per', type=int, default=20)
ap.add_argument('--batches', type=int, default=10)
ap.add_argument('--seed0', type=int, default=100)
ap.add_argument('--plot-only', action='store_true')
a = ap.parse_args()

VINN, V0, V1, TEND, T = 1.55, 1.49, 1.61, 12e-6, 100e-9
SLOPE = (V1 - V0) / TEND            # V per second (1 mV per clock)
LSB = 0.9 / 8
os.makedirs('data/mc', exist_ok=True); os.makedirs('scratch/mc', exist_ok=True)
DUT = ['x1 vdd op on inn inp clk 0 comparator', 'xbp vdd op s 0 buffer',
       'xbn vdd on r 0 buffer', 'xl s q r qb vdd 0 sr_latch']
PRIV = ('op', 'on', 's', 'r', 'q', 'qb')

def build(seed, K):
    s = open('tb_comparator_mc.spice').read()
    for l in DUT:
        assert l in s, l
        s = s.replace(l + '\n', '', 1)
    rep = []
    for k in range(K):
        for l in DUT:
            t = l.split()
            rep.append(' '.join([t[0] + f'_{k}'] + [x + f'_{k}' if x in PRIV else x for x in t[1:-1]] + [t[-1]]))
    s = s.replace('VDD vdd 0 3.3', '\n'.join(rep) + '\nVDD vdd 0 3.3')
    s = re.sub(r'\.option seed=\d+', f'.option seed={seed}', s)
    ctl = ('save v(clk) v(inp) ' + ' '.join(f'v(q_{k})' for k in range(K)) + '\ntran 20p 12u\n'
           + ''.join(f'meas tran tr{k} when v(q_{k})=1.65 rise=1 from=150n\n' for k in range(K))
           + ''.join(f'meas tran tf{k} when v(q_{k})=1.65 fall=1 from=0\n' for k in range(K)))
    s = re.sub(r'\.control.*?\.endc', '.control\n' + ctl + '.endc', s, flags=re.S)
    f = f'scratch/mc/mc_seed{seed}.spice'; open(f, 'w').write(s); return f

res = []   # (seed, k, offset_V or nan, flag)
if not a.plot_only:
    for b in range(a.batches):
        seed = a.seed0 + b; f = build(seed, a.per); t0 = time.time()
        out = subprocess.run(['ngspice', '-b', f], capture_output=True, text=True).stdout
        for k in range(a.per):
            mr = re.search(rf'^tr{k}\s*=\s*(\S+)', out, re.M)
            if mr:
                tr = float(mr.group(1)); edge = np.floor(tr / T) * T
                vflip = V0 + SLOPE * edge - 0.5e-3
                res.append((seed, k, vflip - VINN, 'ok'))
            else:
                mf = re.search(rf'^tf{k}\s*=\s*(\S+)', out, re.M)
                res.append((seed, k, np.nan, 'above_range' if mf else 'below_range'))
        print(f'batch {b+1}/{a.batches} seed {seed}: {time.time()-t0:.0f}s', flush=True)
    with open('data/mc/offsets.txt', 'w') as fo:
        fo.write('# seed copy offset_mV flag\n')
        for s_, k, o, fl in res: fo.write(f'{s_} {k} {o*1e3:.3f} {fl}\n')

rows = [l.split() for l in open('data/mc/offsets.txt') if not l.startswith('#')]
off = np.array([float(r[2]) for r in rows if r[3] == 'ok'])      # mV
bad = [r for r in rows if r[3] != 'ok']
mu, sd = off.mean(), off.std(ddof=1); n = len(off)
lsb = LSB * 1e3
summary = (f'N = {n} comparators ({len(bad)} out of range)\n'
           f'mean = {mu:+.2f} mV   sigma = {sd:.2f} mV   3sigma = {3*sd:.1f} mV = {3*sd/lsb:.3f} LSB\n'
           f'min = {off.min():+.1f} mV   max = {off.max():+.1f} mV   (LSB = {lsb:.1f} mV)\n'
           f'target 3sigma <= 0.25 LSB = {0.25*lsb:.1f} mV  ->  {"PASS" if 3*sd <= 0.25*lsb else "FAIL"}\n')
print(summary); open('data/mc/summary.txt', 'w').write(summary)

import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
fig, ax = plt.subplots(figsize=(10, 5.6), dpi=110)
bins = np.arange(np.floor(off.min()) - 2, np.ceil(off.max()) + 3, 1.0)
ax.hist(off, bins=bins, color='#93a1a1', edgecolor='#586e75', label=f'{n} Monte Carlo comparators')
x = np.linspace(-0.6 * lsb, 0.6 * lsb, 600)
ax.plot(x, n * 1.0 * np.exp(-0.5 * ((x - mu) / sd) ** 2) / (sd * np.sqrt(2 * np.pi)), color='#b58900', lw=2,
        label=f'Gaussian fit: mean {mu:+.1f} mV, sigma {sd:.1f} mV')
for v, c, ls, lab in ((mu - 3 * sd, '#cb4b16', '--', f'mean ± 3 sigma (±{3*sd:.0f} mV)'), (mu + 3 * sd, '#cb4b16', '--', None),
                      (-0.25 * lsb, '#268bd2', '-', f'target ±0.25 LSB (±{0.25*lsb:.0f} mV)'), (0.25 * lsb, '#268bd2', '-', None),
                      (-0.5 * lsb, '#dc322f', ':', f'INL limit ±0.5 LSB (±{0.5*lsb:.0f} mV)'), (0.5 * lsb, '#dc322f', ':', None)):
    ax.axvline(v, color=c, ls=ls, lw=1.6, label=lab)
ax.set_xlim(-0.6 * lsb, 0.6 * lsb)
ax.set_xlabel('comparator offset  =  V(inp) at which the decision flips  −  V(inn)   [mV]')
ax.set_ylabel('number of comparators')
ax.set_title('StrongARM comparator offset from transistor mismatch (GF180, typical, 27 °C, inn = 1.55 V)')
ax.legend(fontsize=8.5, loc='upper right'); ax.grid(alpha=0.3)
fig.tight_layout(); fig.savefig('data/mc/mc_offset.png'); print('wrote data/mc/mc_offset.png')
