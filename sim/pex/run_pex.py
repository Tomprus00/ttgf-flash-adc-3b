"""Post-layout (PEX) simulation of the whole chip: the extracted top cell
(sim/pex/tt_um_tomprus00_flash_adc_3b_pex.spice: all devices + 1096 parasitic caps incl. coupling)
in the same full-ADC testbench as tb_flash.spice (500 ohm pad path + 5 pF pad on VIN, 100 fF loads).
Run from flash_adc/sim:  python3 pex/run_pex.py [corner ...]"""
import re, subprocess, sys, time
from concurrent.futures import ThreadPoolExecutor
CORNERS = {'tt_27C_3V3': ('typical', 'res_typical', 27, 3.3), 'ss_85C_3V0': ('ss', 'res_ss', 85, 3.0),
           'ff_0C_3V6': ('ff', 'res_ff', 0, 3.6), 'ss_0C_3V0': ('ss', 'res_ff', 0, 3.0),
           'ff_85C_3V6': ('ff', 'res_ss', 85, 3.6)}
D = 'pex'
NET = {'t%d' % k: 'flash_core_0/slice_%d/tap' % k for k in range(7)}
NET.update({'op3': 'flash_core_0/slice_3/slice_row_0/op', 'on3': 'flash_core_0/slice_3/slice_row_0/on',
            's3': 'flash_core_0/slice_3/slice_row_0/nand2_0/a', 'r3': 'flash_core_0/slice_3/slice_row_0/nand2_1/b',
            'clki': 'flash_core_0/slice_6/clk'})
PORTS = ('clk ena rst_n ua[0] ua[1] ua[2] ua[3] ua[4] ua[5] ua[6] ua[7] ' + ' '.join(f'ui_in[{i}]' for i in range(8)) + ' ' +
         ' '.join(f'uio_in[{i}]' for i in range(8)) + ' ' + ' '.join(f'uio_oe[{i}]' for i in range(8)) + ' ' +
         ' '.join(f'uio_out[{i}]' for i in range(8)) + ' ' + ' '.join(f'uo_out[{i}]' for i in range(8)) + ' VDPWR VGND').split()

def conn(p):
    m = {'clk': 'clk', 'ena': 'vdd', 'ua[0]': 'vin', 'VDPWR': 'vdd', 'VGND': '0'}
    m.update({f'uo_out[{i}]': f'y{i}' for i in range(3)}); m.update({f'uio_out[{i}]': f'd{i}' for i in range(7)})
    if p in m: return m[p]
    if p.startswith(('ui_in', 'uio_in', 'rst_n', 'ua[')): return '0'
    return 'nc_' + re.sub(r'\W', '_', p)          # tied-off outputs, left open (driven by the tie cells)

def build(name):
    mos, res, temp, vdd = CORNERS[name]
    s = open('tb_flash.spice').read()
    s = s.split('\n.subckt flash_core')[0]           # testbench part only (drop schematic subckts)
    out = []
    for l in s.split('\n'):
        w = l.split()
        if not w: out.append(l); continue
        if w[0] in ('x1', 'VREFH', 'VREFL', 'RPH', 'RPL'): continue
        if l.startswith('meas tran i_ref'): continue
        out.append(l)
    s = '\n'.join(out)
    s = s.replace(' i(vrefh)', '').replace(' v(vrefh) v(vrefl)', '')
    for k, n in NET.items():
        s = s.replace(f'v(x1.{k})', f'v(x1.{n})')
    s = re.sub(r'^write .*$', '', s, flags=re.M)
    s = s.replace('data/tb_flash_tran.txt', f'{D}/{name}.txt')
    s = re.sub(r'(sm141064\.ngspice) typical', rf'\1 {mos}', s)
    s = re.sub(r'(sm141064\.ngspice) res_typical', rf'\1 {res}\n.temp {temp}', s)
    s = re.sub(r'^VDD vdd 0 \S+', f'VDD vdd 0 {vdd}', s, flags=re.M)
    s = re.sub(r'pulse\(0 3\.3 ', f'pulse(0 {vdd} ', s)
    inst = 'x1 ' + ' '.join(conn(p) for p in PORTS) + ' tt_um_tomprus00_flash_adc_3b'
    s = s.replace('.control', inst + '\n.include pex/tt_um_tomprus00_flash_adc_3b_pex.spice\n.control\nset num_threads=4', 1)   # 5 runs x 4 = 20 cores
    f = f'{D}/{name}.spice'; open(f, 'w').write(s + '\n.end\n'); return f, vdd

def run(name):
    t0 = time.time(); f, vdd = build(name)
    out = subprocess.run(['ngspice', '-b', f], capture_output=True, text=True).stdout
    open(f'{D}/{name}.log', 'w').write(out)
    txt = f'{D}/{name}.txt'
    L = open(txt).read().split('\n', 1)
    for k, n in NET.items():
        L[0] = L[0].replace(f'v(x1.{n})', f'v(x1.{k})')
    open(txt, 'w').write(L[0] + '\n' + L[1])
    vl, vh = vdd * 10 / 30, vdd * 18 / 30
    chk = subprocess.run(['python3', 'tools/flash_meas.py', txt, f'{vl}', f'{vh}'], capture_output=True, text=True).stdout
    open(f'{D}/{name}.meas', 'w').write(chk)
    m = dict(re.findall(r'^(i_vdd|td_buf|tr_clki)\s*=\s*(\S+)', out, re.M))
    w = re.search(r'(\d+) wrong', chk).group(1); r = re.search(r'thermometer\): (\d+)', chk).group(1)
    kick = max(float(l.split()[2]) for l in chk.splitlines() if re.match(r'\s+t[0-6]\s', l))
    P = abs(float(m['i_vdd'])) * vdd * 1e6
    return (f'PEX {name:11s} wrong={w:>2s}/38 real_errors={r}  max_kick={kick:5.1f} mV  P={P:6.1f} uW  '
            f'td_buf={float(m.get("td_buf", "nan"))*1e9:.2f} ns  ({time.time()-t0:.0f}s)')

if __name__ == '__main__':
    names = sys.argv[1:] or ['tt_27C_3V3', 'ss_85C_3V0', 'ff_85C_3V6']
    with ThreadPoolExecutor(len(names)) as ex:
        res = list(ex.map(run, names))
    open(f'{D}/summary.txt', 'w').write('\n'.join(res) + '\n'); print('\n'.join(res))
