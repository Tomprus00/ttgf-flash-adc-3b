"""Whole-ADC PVT corner check (minimum set before layout).

Takes the netlisted testbench (sim/tb_flash.spice, i.e. flash_core with clock buffer,
output drivers, VIN cap, 500 ohm pad paths, pin loads) and re-runs it at a few corners:
MOS corner, resistor corner, temperature, VDD (clock amplitude follows VDD, since TT's clk
comes from the 3.3 V digital domain).

usage:  python3 tools/flash_corners.py            (runs + plots)
        python3 tools/flash_corners.py --plot-only
outputs: data/corners/<name>.txt, data/corners/summary.txt, data/corners/corners.png
"""
import re, subprocess, sys, time, os
import numpy as np

CORNERS = [  # name, mos, res, temp, vdd
    ('tt_27C_3V3', 'typical', 'res_typical', 27, 3.3),
    ('ss_85C_3V0', 'ss', 'res_ss', 85, 3.0),
    ('ff_0C_3V6', 'ff', 'res_ff', 0, 3.6),
    ('ss_0C_3V0', 'ss', 'res_ff', 0, 3.0),
    ('ff_85C_3V6', 'ff', 'res_ss', 85, 3.6),
]
os.makedirs('data/corners', exist_ok=True); os.makedirs('scratch/corners', exist_ok=True)

def build(name, mos, res, temp, vdd):
    s = open('tb_flash.spice').read()
    s = re.sub(r'(sm141064\.ngspice) typical', rf'\1 {mos}', s)
    s = re.sub(r'(sm141064\.ngspice) res_typical', rf'\1 {res}\n.temp {temp}', s)
    s = re.sub(r'^VDD vdd 0 \S+', f'VDD vdd 0 {vdd}', s, flags=re.M)
    s = re.sub(r'pulse\(0 3\.3 ', f'pulse(0 {vdd} ', s)
    s = re.sub(r'^write .*$', '', s, flags=re.M)
    s = s.replace('data/tb_flash_tran.txt', f'data/corners/{name}.txt')
    f = f'scratch/corners/{name}.spice'; open(f, 'w').write(s); return f

if '--plot-only' not in sys.argv:
    lines = []
    for name, mos, res, temp, vdd in CORNERS:
        t0 = time.time()
        out = subprocess.run(['ngspice', '-b', build(name, mos, res, temp, vdd)], capture_output=True, text=True).stdout
        meas = dict(re.findall(r'^(i_vdd|i_ref|tr_clki|tf_clki|td_buf)\s*=\s*(\S+)', out, re.M))
        chk = subprocess.run(['python3', 'tools/flash_meas.py', f'data/corners/{name}.txt'], capture_output=True, text=True).stdout
        wrong = re.search(r'(\d+) wrong', chk).group(1); real = re.search(r'threshold, or code != thermometer\): (\d+)', chk).group(1)
        pw = abs(float(meas['i_vdd'])) * vdd * 1e6 + abs(float(meas['i_ref'])) * 0.9 * 1e6
        l = (f'{name:12s} {mos:8s} {res:12s} wrong={wrong:>2s}/38 real_errors={real}  '
             f'clk_rise={float(meas["tr_clki"])*1e12:4.0f}ps buf_delay={float(meas["td_buf"])*1e12:4.0f}ps  '
             f'I_vdd={abs(float(meas["i_vdd"]))*1e6:5.1f}uA I_ref={abs(float(meas["i_ref"]))*1e6:5.2f}uA P={pw:5.1f}uW  ({time.time()-t0:.0f}s)')
        print(l, flush=True); lines.append(l)
    open('data/corners/summary.txt', 'w').write('\n'.join(lines) + '\n')

import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
fig, ax = plt.subplots(figsize=(10, 6), dpi=110)
cols = ['#586e75', '#dc322f', '#268bd2', '#b58900', '#6c71c4']
vl, vh = 1.1, 2.0; step = (vh - vl) / 8
x = np.linspace(1.0, 2.1, 1000)
ax.plot(x, np.clip(np.floor((x - vl) / step), 0, 7), color='#93a1a1', lw=6, alpha=0.45, label='ideal ADC')
for i, (name, *_ ) in enumerate(CORNERS):
    f = f'data/corners/{name}.txt'
    if not os.path.exists(f): continue
    hdr = open(f).readline().split(); d = np.loadtxt(f, skiprows=1)
    c = {(h[2:-1] if h.startswith('v(') else h): d[:, k] for k, h in enumerate(hdr)}
    t = c['time']; edges = np.arange(100e-9, t[-1] - 100e-9, 100e-9)
    vdd = [v for n, *_, v in CORNERS if n == name][0]
    vin = np.interp(edges, t, c['vin'])
    code = sum((np.interp(edges + 45e-9, t, c[f'y{b}']) > vdd / 2).astype(int) << b for b in range(3))
    ax.plot(vin, code + (i - 2) * 0.07, 'o', ms=4, color=cols[i], label=name.replace('_', ' '))
for k in range(7): ax.axvline(vl + step * (k + 1), color='#eee8d5', lw=0.8, zorder=0)
ax.set_xlabel('VIN on the chip [V]   (thin lines = ideal thresholds t0..t6)'); ax.set_ylabel('output code y2 y1 y0  (one dot per conversion, corners nudged apart)')
ax.set_title('Whole flash ADC across corners: code vs VIN (100 ns clock, 10 kΩ ladder, 500 Ω pads, VIN cap 7 pF)', fontsize=10)
ax.set_yticks(range(8)); ax.grid(alpha=0.25); ax.legend(fontsize=9, loc='upper left')
fig.tight_layout(); fig.savefig('data/corners/corners.png'); print('wrote data/corners/corners.png')
