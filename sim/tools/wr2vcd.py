#!/usr/bin/env python3
"""Convert ngspice `wrdata` output (with `set wr_singlescale` + `set wr_vecnames`) to VCD + .gtkw.

Analog vectors become VCD `real` variables (shown as analog traces in GTKWave).
Vectors listed with --digital are also thresholded at --vth into 1-bit wires, and
--bus NAME=v2,v1,v0 builds a multi-bit bus (MSB first) from thresholded vectors.

usage: wr2vcd.py data.txt out.vcd [--digital a,b] [--bus code=y2,y1,y0] [--vth 0.9]
"""
import argparse
import os

ap = argparse.ArgumentParser()
ap.add_argument('src')
ap.add_argument('dst')
ap.add_argument('--digital', default='')
ap.add_argument('--bus', action='append', default=[])
ap.add_argument('--vth', type=float, default=0.9)
ap.add_argument('--timescale_ps', type=int, default=1)
a = ap.parse_args()

rows = [l.split() for l in open(a.src) if l.strip()]
hdr = rows[0]
data = [[float(x) for x in r] for r in rows[1:]]
names = hdr[1:]
clean = [n.replace('v(', '').replace(')', '').replace('[', '_').replace(']', '').replace('/', '_').replace('.', '_') for n in names]
dig = [d.strip() for d in a.digital.split(',') if d.strip()]
buses = []
for b in a.bus:
    n, sig = b.split('=')
    buses.append((n, [s.strip() for s in sig.split(',')]))

ids = {}
def nid(i):
    s, n = '', i + 33
    while True:
        s += chr(33 + (n - 33) % 94)
        n = (n - 33) // 94
        if n == 0:
            return s
        n += 32

k = 0
out = ['$timescale 1ps $end', '$scope module tb $end']
for c in clean:
    ids[('r', c)] = nid(k); k += 1
    out.append(f'$var real 64 {ids[("r", c)]} {c} $end')
for c in dig:
    ids[('d', c)] = nid(k); k += 1
    out.append(f'$var wire 1 {ids[("d", c)]} {c}_d $end')
for n, sig in buses:
    ids[('b', n)] = nid(k); k += 1
    out.append(f'$var wire {len(sig)} {ids[("b", n)]} {n} [{len(sig)-1}:0] $end')
out += ['$upscope $end', '$enddefinitions $end']

col = {c: i + 1 for i, c in enumerate(clean)}
last = {}
for r in data:
    t = int(round(r[0] * 1e12))
    ch = []
    for c in clean:
        v = r[col[c]]
        key = ('r', c)
        if key not in last or abs(last[key] - v) > 1e-4:
            last[key] = v
            ch.append(f'r{v:.6g} {ids[key]}')
    for c in dig:
        v = '1' if r[col[c]] > a.vth else '0'
        key = ('d', c)
        if last.get(key) != v:
            last[key] = v
            ch.append(f'{v}{ids[key]}')
    for n, sig in buses:
        v = ''.join('1' if r[col[s]] > a.vth else '0' for s in sig)
        key = ('b', n)
        if last.get(key) != v:
            last[key] = v
            ch.append(f'b{v} {ids[key]}')
    if ch:
        out.append(f'#{t}')
        out += ch
open(a.dst, 'w').write('\n'.join(out) + '\n')

# GTKWave save file: analog traces (interpolated, extra height) + digital
g = [f'[dumpfile] "{os.path.abspath(a.dst)}"', '[timestart] 0', '[size] 1600 1000', '[pos] 0 0',
     '[sst_width] 220', '[signals_width] 200', '[sst_expanded] 1', '[sst_vpaned_height] 300']
for c in clean:
    g += ['@10420', f'tb.{c}', '@20000', '-', '@20000', '-']
for n, sig in buses:
    g += ['@24', f'tb.{n}[{len(sig)-1}:0]']
for c in dig:
    g += ['@28', f'tb.{c}_d']
open(os.path.splitext(a.dst)[0] + '.gtkw', 'w').write('\n'.join(g) + '\n')
print('wrote', a.dst, 'and .gtkw;', len(data), 'samples,', len(clean), 'analog,', len(dig), 'digital,', len(buses), 'bus')
