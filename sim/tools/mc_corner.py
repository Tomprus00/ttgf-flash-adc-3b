"""Re-simulate chosen Monte Carlo seeds at other conditions (corner, temperature, tap).

Same seed + same netlist structure => every transistor gets the same mismatch draws,
so the same 20 "chips" are seen under new conditions (paired comparison).

usage: python3 tools/mc_corner.py --seed 105 --conds "tt,27,1.55 tt,27,1.2125 ss,85,1.2125"
output: data/mc/corner_seed<seed>.txt  (cond copy offset_mV flag)
"""
import argparse, re, subprocess, time
import numpy as np

ap = argparse.ArgumentParser()
ap.add_argument('--seed', type=int, default=105)
ap.add_argument('--per', type=int, default=20)
ap.add_argument('--conds', required=True)
ap.add_argument('--range', type=float, default=0.04)
a = ap.parse_args()

T = 100e-9
CORNER = {'tt': 'typical', 'ss': 'ss', 'ff': 'ff', 'sf': 'sf', 'fs': 'fs'}
DUT = ['x1 vdd op on inn inp clk 0 comparator', 'xbp vdd op s 0 buffer',
       'xbn vdd on r 0 buffer', 'xl s q r qb vdd 0 sr_latch']
PRIV = ('op', 'on', 's', 'r', 'q', 'qb')

def build(corner, temp, vinn, K, tag):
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
    s = re.sub(r'\.option seed=\d+', f'.option seed={a.seed}\n.temp {temp}', s)
    s = re.sub(r'(sm141064\.ngspice) typical', rf'\1 {CORNER[corner]}', s)
    v0, v1 = vinn - a.range, vinn + a.range
    tend = (v1 - v0) / 1e-3 * T                       # 1 mV per clock
    s = re.sub(r'^VN inn 0 .*$', f'VN inn 0 {vinn}', s, flags=re.M)
    s = re.sub(r'^VP inp 0 .*$', f'VP inp 0 pwl(0 {v0} {tend:.4g} {v1})', s, flags=re.M)
    ctl = (f'tran 20p {tend:.4g}\n'
           + ''.join(f'meas tran tr{k} when v(q_{k})=1.65 rise=1 from=150n\n' for k in range(K))
           + ''.join(f'meas tran tf{k} when v(q_{k})=1.65 fall=1 from=0\n' for k in range(K)))
    s = re.sub(r'\.control.*?\.endc', '.control\n' + ctl + '.endc', s, flags=re.S)
    f = f'scratch/mc/corner_{tag}.spice'; open(f, 'w').write(s)
    return f, v0, (v1 - v0) / tend

out_f = f'data/mc/corner_seed{a.seed}.txt'
with open(out_f, 'w') as fo:
    fo.write('# cond copy offset_mV flag\n')
    for c in a.conds.split():
        corner, temp, vinn = c.split(','); temp = float(temp); vinn = float(vinn)
        tag = f'{a.seed}_{corner}_{temp:g}_{vinn:g}'
        f, v0, slope = build(corner, temp, vinn, a.per, tag); t0 = time.time()
        out = subprocess.run(['ngspice', '-b', f], capture_output=True, text=True).stdout
        offs = []
        for k in range(a.per):
            mr = re.search(rf'^tr{k}\s*=\s*(\S+)', out, re.M)
            if mr:
                edge = np.floor(float(mr.group(1)) / T) * T
                o = (v0 + slope * edge - 0.5e-3 - vinn) * 1e3; fl = 'ok'; offs.append(o)
            else:
                o = float('nan'); fl = 'above_range' if re.search(rf'^tf{k}\s*=', out, re.M) else 'below_range'
            fo.write(f'{c} {k} {o:.3f} {fl}\n')
        fo.flush()
        o = np.array(offs)
        print(f'{c:18s} n={len(o):2d}  sigma={o.std(ddof=1):5.2f} mV  min={o.min():+6.1f}  max={o.max():+6.1f}  '
              f'copy16={o[16] if len(o) > 16 else float("nan"):+6.1f}  ({time.time()-t0:.0f}s)', flush=True)
print('wrote', out_f)
