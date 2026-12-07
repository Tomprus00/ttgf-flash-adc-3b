"""Whole-ADC corners with the ON-CHIP reference divider (10 / 8 / 12 units of 10 kOhm from VDD)
and finger tap/VIN caps (4 x W16/L4, each finger modelled as 4 series segments for channel R).
Run from flash_adc/sim:  python3 scratch/refdiv/run_corners.py"""
import re, subprocess, time, sys
from concurrent.futures import ThreadPoolExecutor
CORNERS = [('tt_27C_3V3', 'typical', 'res_typical', 27, 3.3), ('ss_85C_3V0', 'ss', 'res_ss', 85, 3.0),
           ('ff_0C_3V6', 'ff', 'res_ff', 0, 3.6), ('ss_0C_3V0', 'ss', 'res_ff', 0, 3.0),
           ('ff_85C_3V6', 'ff', 'res_ss', 85, 3.6)]
D = 'scratch/refdiv'

def stmt_replace(s, name, new):
    L = s.split('\n'); o = []; i = 0; hit = 0
    while i < len(L):
        if L[i].startswith(name + ' '):
            i += 1
            while i < len(L) and L[i].startswith('+'): i += 1
            o += new; hit += 1; continue
        o.append(L[i]); i += 1
    assert hit, name
    return '\n'.join(o)

def chain(p, g, n, Lu, W, m):
    nd = ['vss'] + [f'{p}_n{k}' for k in range(1, n)] + ['vss']
    return [f'X{p}_s{k} {nd[k]} {g} {nd[k+1]} vss nfet_03v3 L={Lu}u W={W}u m={m}' for k in range(n)]

def base():
    s = open('tb_flash.spice').read()
    s = stmt_replace(s, 'XM_CAP', chain('MCAP', 'inn', 4, 1, 16, 4))
    s = stmt_replace(s, 'XM_CVIN', chain('MCVIN', 'vin', 4, 1, 16, 28))
    for n in ('VREFH', 'VREFL', 'RPH', 'RPL'):
        s = stmt_replace(s, n, [])
    s = re.sub(r'^meas tran i_ref .*$', '', s, flags=re.M).replace(' i(vrefh)', '')
    R = 'ppolyf_u_1k r_width=2e-6 r_length={Lu}'.replace('{Lu}', '19.6e-6')
    div = [f'XRB{k} {"vss" if k == 1 else f"nb{k-1}"} {"vrefl" if k == 10 else f"nb{k}"} vss {R}' for k in range(1, 11)]
    div += [f'XRT{k} {"vrefh" if k == 1 else f"nt{k-1}"} {"vdd" if k == 12 else f"nt{k}"} vss {R}' for k in range(1, 13)]
    s = re.sub(r'(^\.subckt flash_core [^\n]*\n(?:\+[^\n]*\n)*)', lambda m: m.group(1) + '\n'.join(div) + '\n', s, count=1, flags=re.M)
    assert 'XRB10' in s
    return s

def build(name, mos, res, temp, vdd):
    s = base()
    s = re.sub(r'(sm141064\.ngspice) typical', rf'\1 {mos}', s)
    s = re.sub(r'(sm141064\.ngspice) res_typical', rf'\1 {res}\n.temp {temp}', s)
    s = re.sub(r'^VDD vdd 0 \S+', f'VDD vdd 0 {vdd}', s, flags=re.M)
    s = re.sub(r'pulse\(0 3\.3 ', f'pulse(0 {vdd} ', s)
    s = re.sub(r'^write .*$', '', s, flags=re.M)
    s = s.replace('data/tb_flash_tran.txt', f'{D}/{name}.txt')
    f = f'{D}/{name}.spice'; open(f, 'w').write(s); return f

def run(c):
    name, mos, res, temp, vdd = c; t0 = time.time()
    out = subprocess.run(['ngspice', '-b', build(*c)], capture_output=True, text=True).stdout
    open(f'{D}/{name}.log', 'w').write(out)
    meas = dict(re.findall(r'^(i_vdd)\s*=\s*(\S+)', out, re.M))
    vl, vh = vdd * 10 / 30, vdd * 18 / 30
    chk = subprocess.run(['python3', 'tools/flash_meas.py', f'{D}/{name}.txt', f'{vl}', f'{vh}'], capture_output=True, text=True).stdout
    open(f'{D}/{name}.meas', 'w').write(chk)
    w = re.search(r'(\d+) wrong', chk).group(1); r = re.search(r'thermometer\): (\d+)', chk).group(1)
    kick = max(float(l.split()[2]) for l in chk.splitlines() if re.match(r'\s+t[0-6]\s', l))
    resid = max(float(l.split()[-1]) for l in chk.splitlines() if re.match(r'\s+t[0-6]\s', l))
    P = abs(float(meas['i_vdd'])) * vdd * 1e6
    return (f'{name:11s} refs {vl:.3f}/{vh:.3f} V  wrong={w:>2s}/38 real_errors={r}  max_kick={kick:5.1f} mV '
            f'max_tap_err_before_edge={resid:5.2f} mV  P={P:6.1f} uW  ({time.time()-t0:.0f}s)')

if __name__ == '__main__':
    sel = [c for c in CORNERS if len(sys.argv) < 2 or c[0] in sys.argv[1:]]
    with ThreadPoolExecutor(len(sel)) as ex:
        res = list(ex.map(run, sel))
    open(f'{D}/summary.txt', 'w').write('\n'.join(res) + '\n'); print('\n'.join(res))
