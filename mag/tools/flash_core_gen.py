#!/usr/bin/env python3
"""flash_core floorplan (all um, x = 0 at the left edge of slice 0):

  outrow   [clkbuf][ encoder (15 cells) ][xod0..6][xoy0..2]   ports clk, d0-6, y0-2 (metal3)
  channel  th0..th6: metal2 up from each slice -> metal3 track -> metal2 riser into outrow
  slices   7 x slice (22.9 wide, comparator + buffers + latch), y = -23.3 .. 31.3
  buses    clk (metal2, y -24.6) and vin (metal2, y -25.6) under all slices
  ladder   8 x ppolyf_u_1k (2 x 19.6) on the slice boundaries, snake-connected:
           taps alternate top/bottom; each tap is right under its comparator's inn
  CVIN     7 x (4 fingers W16/L4 nfet cap) on vin, one under each slice
  refs     10 + 12 rlad units under CVIN: vrefl = 10/30 VDD, vrefh = 18/30 VDD (no pins)
  power    vss strap (metal1) on the left, vdd strap (metal1) on the right
Usage: flash_core_gen.py   (writes tools/specs/outrow.tcl and tools/specs/flash_core.tcl)
"""
import os, sys
sys.path.insert(0, os.path.dirname(__file__))
import rowroute, slice_gen

N = 7
S = slice_gen.build()                       # also (re)writes slice.tcl / slice_row.tcl
P, CX = S['P'], S['CX']
Y_CLK, Y_VIN = -24.6, -25.6
YL = -48.5                                  # ladder resistor origin y (cell is 2 x 20.82)
YC_TOP, YC_BOT = YL + 20.64, YL + 0.18      # resistor contact centre lines
CAP_TOP = -50.5                             # top of the CVIN poly
X_VSS, X_CLKI, X_VIN = -5.25, -2.0, -3.0
X_VDD = N * P + 4.75
DIV_PITCH = 3.5                             # divider resistor pitch (HRES.1: 0.4 um between resistor implants)

ENC = [('xk1', 'inv', {'in': 'd1', 'out': 'k1'}), ('x6', 'nand2', {'b': 'k1', 'a': 'd0', 'out': 'e1'}),
       ('xk3', 'inv', {'in': 'd3', 'out': 'k3'}), ('x7', 'nand2', {'b': 'k3', 'a': 'd2', 'out': 'e3'}),
       ('x3', 'nand2', {'b': 'k3', 'a': 'd1', 'out': 'n1'}), ('x11', 'nand2', {'b': 'e3', 'a': 'e1', 'out': 'o13'}),
       ('x13', 'inv', {'in': 'o13', 'out': 'o13b'}), ('xk5', 'inv', {'in': 'd5', 'out': 'k5'}),
       ('x4', 'nand2', {'b': 'k5', 'a': 'n1', 'out': 'y1'}), ('x9', 'nand2', {'b': 'k5', 'a': 'd4', 'out': 'e5'}),
       ('xk6', 'inv', {'in': 'd6', 'out': 'k6'}), ('x12', 'nand2', {'b': 'k6', 'a': 'e5', 'out': 'o57'}),
       ('x14', 'inv', {'in': 'o57', 'out': 'o57b'}), ('x15', 'nand2', {'b': 'o57b', 'a': 'o13b', 'out': 'y0'}),
       ('x16', 'buffer', {'in': 'd3', 'out': 'y2'})]


def ren(n):  # encoder net names -> flash_core names
    return f'th{n[1]}' if n in [f'd{i}' for i in range(7)] else f'ye{n[1]}' if n in ('y0', 'y1', 'y2') else n


ROW = [('xck1', 'inv', {'in': 'clk', 'out': 'ckm'}), ('xck2', 'inv6', {'in': 'ckm', 'out': 'clki'})]
ROW += [('e' + i, c, {p: ren(n) for p, n in conn.items()}) for i, c, conn in ENC]
ROW += [(f'xod{i}', 'buffer', {'in': f'th{i}', 'out': f'd{i}'}) for i in range(7)]
ROW += [(f'xoy{j}', 'buffer', {'in': f'ye{j}', 'out': f'y{j}'}) for j in range(3)]
OUT_PORTS = ['clk'] + [f'd{i}' for i in range(7)] + [f'y{j}' for j in range(3)]


def main():
    L = []
    P_ = L.append

    def box(x1, y1, x2, y2, *layers):
        P_(f'B {x1:.3f} {y1:.3f} {x2:.3f} {y2:.3f}' + ''.join(f' ; paint {l}' for l in layers))

    def vl(layer, x, y1, y2, w=0.28): box(x - w / 2, min(y1, y2) - w / 2, x + w / 2, max(y1, y2) + w / 2, layer)
    def hl(layer, y, x1, x2, w=0.28): box(min(x1, x2) - w / 2, y - w / 2, max(x1, x2) + w / 2, y + w / 2, layer)

    def v1(x, y):
        box(x - 0.19, y - 0.19, x + 0.19, y + 0.19, 'metal1', 'metal2'); box(x - 0.13, y - 0.13, x + 0.13, y + 0.13, 'via1')

    def v2(x, y):
        box(x - 0.19, y - 0.19, x + 0.19, y + 0.19, 'metal2', 'metal3'); box(x - 0.14, y - 0.14, x + 0.14, y + 0.14, 'via2')

    def label(name, layer, x1, y1, x2, y2):
        box(x1, y1, x2, y2, layer); P_(f'label {name} FreeSans 0.3um 0 0 0 c {layer}'); P_('port make')

    # ---------------- channel + outrow riser positions
    pins = rowroute.pin_xs(ROW)
    pinx = sorted(pins.values())
    exits = {f'th{i}': i * P + S['xth'] for i in range(N)}
    risers = {}
    for i in range(N):
        n = f'th{i}'
        target = min(x for (inst, p), x in pins.items() if dict((r[0], r[2]) for r in ROW)[inst][p] == n) - 0.9
        taken = pinx + list(risers.values()) + [x for m, x in exits.items() if m != n] + [X_CLKI]
        cand = sorted((round(target + s * 0.05 * k, 3) for k in range(400) for s in (1, -1)), key=lambda x: abs(x - target))
        risers[n] = next(x for x in cand if x > 0.5 and all(abs(x - t) >= 0.7 for t in taken))
    # channel tracks: left-edge packing
    ych0 = S['top'] + 0.8
    ends, trk = [], {}
    for n in sorted(exits, key=lambda n: min(exits[n], risers[n])):
        lo, hi = sorted((exits[n], risers[n]))
        for t, e in enumerate(ends):
            if lo - e >= 1.0:
                ends[t] = hi; trk[n] = t; break
        else:
            ends.append(hi); trk[n] = len(ends) - 1
    ych = {n: ych0 + 0.8 * t for n, t in trk.items()}
    YOUT = ych0 + 0.8 * (len(ends) - 1) + 0.14 + 1.9          # outrow origin y
    spec = dict(CELL='outrow', ROW=ROW, PORTS=OUT_PORTS,
                RISERS={**{n: [(risers[n], ych[n] - YOUT)] for n in risers}, 'clki': [(X_CLKI, Y_CLK - YOUT)]})
    rl, oi = rowroute.build(spec)

    P_('proc B {x1 y1 x2 y2} { box ${x1}um ${y1}um ${x2}um ${y2}um }')
    P_('load flash_core')
    for i in range(N):
        P_(f'B {i * P:.3f} 0 {i * P:.3f} 0'); P_(f'getcell slice child 0 0 parent {i * P:.3f}um 0'); P_('select clear')
    P_(f'B 0 {YOUT:.3f} 0 {YOUT:.3f}'); P_(f'getcell outrow child 0 0 parent 0 {YOUT:.3f}um'); P_('select clear')
    for k in range(N + 1):
        x0 = k * P - 1.0
        P_(f'B {x0:.3f} {YL} {x0:.3f} {YL}'); P_(f'getcell rlad child 0 0 parent {x0:.3f}um {YL}um'); P_('select clear')

    # ---------------- channel: th exits -> tracks -> outrow risers
    for n in exits:
        xe, xr, y = exits[n], risers[n], ych[n]
        vl('metal2', xe, S['top'] - 0.3, y); v2(xe, y); hl('metal3', y, xe, xr); v2(xr, y)

    # ---------------- buses under the slices
    for i in range(N):
        x = i * P
        vl('metal2', x + CX - 4.3, -23.3, Y_CLK)                 # clk
        vl('metal3', x + CX - 2.8, -23.3, Y_VIN); v2(x + CX - 2.8, Y_VIN)   # vin
    hl('metal2', Y_CLK, X_CLKI, (N - 1) * P + CX - 4.3)
    hl('metal2', Y_VIN, X_VIN, (N - 1) * P + CX - 2.8)

    # ---------------- ladder: R(k+1) centred on x = k*P; tap t_i joins R(i+1) and R(i+2)
    for i in range(N):
        yc = YC_TOP if i % 2 == 0 else YC_BOT
        box(i * P - 0.99, yc - 0.15, (i + 1) * P + 0.99, yc + 0.15, 'metal1')
        xt = i * P + CX + 2.8
        vl('metal3', xt, -23.3, yc); v1(xt, yc); v2(xt, yc)

    # ---------------- CVIN: 7 x nfet 16 x 16, gate = vin, D/S/B = vss
    ytop_d, ybot_d = CAP_TOP - 0.6, CAP_TOP - 0.6 - 16.0
    yrail = ybot_d - 1.05
    ygb = CAP_TOP + 0.6                                           # gate bus (metal1)
    for i in range(N):
        cx = i * P + P / 2
        xl = cx - 9.22                                            # 4 fingers W16/L4, 5 vss columns
        box(xl, ybot_d, xl + 18.44, ytop_d, 'ndiff')
        for k in range(5):
            x = xl + 0.18 + 4.52 * k
            box(x - 0.115, ybot_d + 0.065, x + 0.115, ytop_d - 0.065, 'ndc')
            box(x - 0.115, yrail, x + 0.115, ytop_d - 0.005, 'metal1')
        for k in range(4):
            g = xl + 0.44 + 4.52 * k
            box(g, ybot_d - 0.3, g + 4.0, CAP_TOP, 'poly')
        box(xl + 0.44, CAP_TOP - 0.38, xl + 0.44 + 3 * 4.52 + 4.0, CAP_TOP, 'poly')   # gate bar
        xp, ypc = cx + 2.26, CAP_TOP - 0.19                       # contact on the 3rd finger's bar
        box(xp - 0.115, ypc - 0.115, xp + 0.115, ypc + 0.115, 'pc')
        box(xp - 0.19, ypc - 0.19, xp + 0.19, ypc + 0.19, 'metal1')
        box(xp - 0.115, ypc, xp + 0.115, ygb, 'metal1')
    xend = (N - 1) * P + P / 2 + 9.3
    hl('metal1', ygb, X_VIN, (N - 1) * P + P / 2 + 2.26, w=0.3)
    vl('metal2', X_VIN, Y_VIN, ygb); v1(X_VIN, ygb)
    box(P / 2 - 9.3, yrail - 0.5, xend, yrail, 'psubdiff')
    box(P / 2 - 9.235, yrail - 0.435, xend - 0.065, yrail - 0.065, 'psc')
    box(X_VSS - 0.25, yrail - 0.5, xend, yrail, 'metal1')

    # ---------------- on-chip references: vss - 10 units - vrefl ... vrefh - 12 units - vdd
    # one row of rlad units under CVIN, pitch DIV_PITCH, snake links like the ladder
    YD = yrail - 0.5 - 1.5 - 20.82                                # divider resistor origin y
    yt, yb = YD + 20.64, YD + 0.18                                # contact centre lines
    def unit(xc):
        P_(f'B {xc - 1.0:.3f} {YD:.3f} {xc - 1.0:.3f} {YD:.3f}')
        P_(f'getcell rlad child 0 0 parent {xc - 1.0:.3f}um {YD:.3f}um'); P_('select clear')
    def link(xa, xb, y): box(min(xa, xb) - 0.99, y - 0.15, max(xa, xb) + 0.99, y + 0.15, 'metal1')
    def chain(xs):                    # xs[0] top = entry; links alternate bottom/top; returns free end (x, y)
        for x in xs: unit(x)
        for j in range(len(xs) - 1):
            link(xs[j], xs[j + 1], yb if j % 2 == 0 else yt)
        return xs[-1], (yt if len(xs) % 2 == 0 else yb)
    # bottom chain RB10 (under R1, x 0) ... RB1: entry = vrefl at the top of the first unit
    xs = [DIV_PITCH * j for j in range(10)]
    xe, ye = chain(xs)
    assert ye == yt
    vl('metal2', 0.0, YC_BOT, yt); v1(0.0, YC_BOT); v1(0.0, yt)  # vrefl (R1 bottom) -> RB10 top
    box(xe - 0.115, yt, xe + 0.115, yrail - 0.25, 'metal1')       # RB1 top -> CVIN vss rail
    # top chain RT1 (under R8) ... RT12: entry = vrefh at the top of the first unit, free end -> vdd
    xs = [N * P - DIV_PITCH * j for j in range(12)]
    xe, ye = chain(xs)
    assert ye == yt
    vl('metal2', N * P, YC_BOT, yt); v1(N * P, YC_BOT); v1(N * P, yt)   # vrefh (R8 bottom) -> RT1 top
    yv = YD + 10.0                                                # vdd: metal2 over the resistor bodies
    v1(xe, yt); vl('metal2', xe, yt, yv); hl('metal2', yv, xe, X_VDD); v1(X_VDD, yv)
    YBOT = YD - 0.2

    # ---------------- power: vss strap left, vdd strap right
    Y0 = S['Y0']
    (vdd_l, vdd_r), (vss_l, vss_r) = oi['rails']['vdd'], oi['rails']['vss']
    box(X_VSS - 0.25, -6.0, 0, -5.5, 'metal1')                    # comparator vss rails
    box(X_VSS - 0.25, Y0 - 1.2, 0, Y0 - 0.7, 'metal1')            # slice digital vss rails
    box(X_VSS - 0.25, YOUT + vss_l[0], 0.2, YOUT + vss_l[1], 'metal1')   # outrow vss
    box(X_VSS - 0.25, yrail - 0.5, X_VSS + 0.25, YOUT + vss_l[1], 'metal1')
    W = oi['width']
    box(N * P, 17.4, X_VDD + 0.25, 17.9, 'metal1')                # comparator vdd rails
    box(N * P, Y0 + 5.1, X_VDD + 0.25, Y0 + 5.6, 'metal1')        # slice digital vdd rails
    box(W - 0.2, YOUT + vdd_r[0], X_VDD + 0.25, YOUT + vdd_r[1], 'metal1')  # outrow vdd
    box(X_VDD - 0.25, YD + 9.5, X_VDD + 0.25, YOUT + vdd_r[1], 'metal1')   # vdd strap, down to the divider

    # ---------------- ports
    for n in OUT_PORTS:
        lo, _ = oi['span'][n]; y = YOUT + oi['track_y'][n]
        label(n, 'metal3', lo - 0.19, y - 0.14, lo + 0.6, y + 0.14)
    label('vin', 'metal2', X_VIN - 0.14, -32.0, X_VIN + 0.14, -31.0)
    label('vss', 'metal1', X_VSS - 0.25, -12.0, X_VSS + 0.25, -11.0)
    label('vdd', 'metal1', X_VDD - 0.25, 20.0, X_VDD + 0.25, 21.0)
    P_('select clear')
    P_('save flash_core')

    here = os.path.dirname(os.path.abspath(__file__))
    open(os.path.join(here, 'specs', 'outrow.tcl'), 'w').write('\n'.join(rl) + '\n')
    open(os.path.join(here, 'specs', 'flash_core.tcl'), 'w').write('\n'.join(L) + '\n')
    top = YOUT + oi['ytop']
    print(oi['summary'])
    print(f'channel tracks {len(ends)}, outrow origin y {YOUT:.2f}, risers', {n: round(x, 2) for n, x in risers.items()})
    print(f'bbox x {X_VSS - 0.25:.2f} .. {max(X_VDD + 0.25, W):.2f}, y {YBOT:.2f} .. {top:.2f}  ->  '
          f'{max(X_VDD + 0.25, W) - X_VSS + 0.25:.1f} x {top - YBOT:.1f} um')


if __name__ == '__main__':
    main()
