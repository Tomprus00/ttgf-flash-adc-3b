#!/usr/bin/env python3
"""Top cell tt_um_tomprus00_flash_adc_3b in the TT GF180 1x2 analog tile (346.64 x 325.36 um).

Starts from the untouched TT template (tools/specs/tt_top_template.mag: 51 metal4 pins + 2 stripes),
then:
  * places flash_core at (OX, OY) - bottom right, analog pin ua[0] is at the bottom right
  * moves the two power stripes (metal4, 2 um, y 5 .. 320.36) onto the core's metal1 straps
    (VGND over the vss strap at the core's left edge, VDPWR over the vdd strap at its right edge),
    with via1/via2/via3 stacks every 3 um along the straps
  * routes clk, d0..d6, y0..y2: metal4 riser from the port (metal3 track in the outrow) up to its own
    metal3 level above the core, metal3 across, metal4 up to the pin (pin-side line = pin width)
  * routes vin: from the core's vin metal2 drop down in metal4, metal3 under the core, metal4 to ua[0]
  * 14 tie cells (tiel/tieh, each with a filltie for the well/substrate taps) under their pins at y TY,
    metal1 rails to the stripes
Writes tools/specs/top.tcl.  Run magic in mag/ after copying the template over the top .mag (tools/build_top.sh does all of it).
"""
import os

HERE = os.path.dirname(os.path.abspath(__file__))
TOP = 'tt_um_tomprus00_flash_adc_3b'
OX, OY = 150.8, 105.37                      # flash_core origin in the tile
TILE_W, TILE_H = 346.64, 325.36
STRIPE_W, SY1, SY2 = 2.0, 5.0, 320.36

# flash_core geometry (core coordinates, um; from the flattened GDS)
CORE_PORTS = {'clk': (0.985, 48.58), 'd0': (61.745, 48.58)}
for k in range(1, 7):
    CORE_PORTS[f'd{k}'] = (67.045 + 5.3 * (k - 1), 47.78)
for k in range(3):
    CORE_PORTS[f'y{k}'] = (98.845 + 5.3 * k, 47.78)
VSS_STRAP = (-5.2, -66.0, 36.0)            # x, y range for the via stacks (metal1 strap -5.5..-4.9)
VDD_STRAP = (165.0, -79.0, 42.0)           # (164.7..165.3; avoid the metal2 at y -81)
VIN_PT = (-3.0, -31.5)                      # on the vin metal2 drop

# TT pins (centre x; top pins y 324.36 .. 325.36, width 0.3)
def top_pin_x(x1): return x1 + 0.15
PIN = {'clk': 331.09, 'ua[0]': 325.82}
for n in range(8):
    PIN[f'uo_out[{n}]'] = 200.05 - 7.28 * n
    PIN[f'uio_out[{n}]'] = 141.81 - 7.28 * n
    PIN[f'uio_oe[{n}]'] = 83.57 - 7.28 * n
NET_PIN = {'clk': 'clk', 'y0': 'uo_out[0]', 'y1': 'uo_out[1]', 'y2': 'uo_out[2]'}
NET_PIN.update({f'd{k}': f'uio_out[{k}]' for k in range(7)})
TIES = [(f'uo_out[{n}]', 'tiel') for n in range(3, 8)] + [('uio_out[7]', 'tiel'), ('uio_oe[7]', 'tiel')] + \
       [(f'uio_oe[{n}]', 'tieh') for n in range(7)]
TIE_OUT = {'tiel': (1.41, 1.09), 'tieh': (1.40, 2.85)}     # output pin centre in the cell
TY = 300.0                                                 # tie row origin y (VSS rail -0.3..0.3, VDD 3.62..4.22)
Y_ROUTE0, Y_PITCH = 172.0, 1.6
Y_VIN = 8.0

L = []
P = L.append


def box(x1, y1, x2, y2, *layers):
    P(f'B {x1:.3f} {y1:.3f} {x2:.3f} {y2:.3f}' + ''.join(f' ; paint {l}' for l in layers))


def via(x, y, n):       # n = 1, 2, 3; pads 0.38, cut 0.26 / 0.28 / 0.28
    lo, hi = {1: ('metal1', 'metal2'), 2: ('metal2', 'metal3'), 3: ('metal3', 'metal4')}[n]
    c = 0.13 if n == 1 else 0.14
    box(x - 0.19, y - 0.19, x + 0.19, y + 0.19, lo, hi)
    box(x - c, y - c, x + c, y + c, f'via{n}')


def stack(x, y, frm=1):
    for n in range(frm, 4):
        via(x, y, n)


def vline(layer, x, y1, y2, w):
    box(x - w / 2, min(y1, y2), x + w / 2, max(y1, y2), layer)


def hline(layer, y, x1, x2, w):
    box(min(x1, x2), y - w / 2, max(x1, x2), y + w / 2, layer)


P('proc B {x1 y1 x2 y2} { box ${x1}um ${y1}um ${x2}um ${y2}um }')
P(f'load {TOP}')
P('addpath $::env(PDK_ROOT)/$::env(PDK)/libs.ref/gf180mcu_fd_sc_mcu7t5v0/mag')

# ---- template stripes out ----
P('B 0.5 4.5 6.5 321'); P('erase metal4'); P('erase labels')

# ---- flash_core ----
P(f'B {OX} {OY} {OX} {OY}'); P(f'getcell flash_core child 0 0 parent {OX}um {OY}um'); P('select clear')

# ---- power stripes + stacks onto the straps ----
stripes = {}
for net, (sx, y1, y2), use in (('VGND', VSS_STRAP, 'ground'), ('VDPWR', VDD_STRAP, 'power')):
    x = OX + sx
    stripes[net] = x
    box(x - STRIPE_W / 2, SY1, x + STRIPE_W / 2, SY2, 'metal4')
    y = y1
    while y <= y2 + 1e-9:
        stack(x, OY + y)
        y += 3.0
    box(x - STRIPE_W / 2, SY1, x + STRIPE_W / 2, SY2)
    P(f'label {net} FreeSans 2um 90 0 0 c metal4')
    P(f'port make {51 if net == "VDPWR" else 52}')
    P(f'port use {use}'); P('port class bidirectional')

# ---- signal routes ----
order = ['clk'] + [f'd{k}' for k in range(7)] + [f'y{k}' for k in range(3)]
for i, net in enumerate(order):
    px, py = OX + CORE_PORTS[net][0], OY + CORE_PORTS[net][1]
    yr = Y_ROUTE0 + i * Y_PITCH
    xp = top_pin_x(PIN[NET_PIN[net]])
    via(px, py, 3)
    vline('metal4', px, py, yr, 0.6)
    via(px, yr, 3)
    hline('metal3', yr, px, xp, 0.6)
    via(xp, yr, 3)
    vline('metal4', xp, yr, TILE_H, 0.3)

# ---- vin ----
vx, vy = OX + VIN_PT[0], OY + VIN_PT[1]
xa = PIN['ua[0]'] + 1.5
stack(vx, vy, 2)
vline('metal4', vx, vy, Y_VIN, 1.0)
box(vx - 0.5, Y_VIN - 0.5, vx + 0.5, Y_VIN + 0.5, 'metal3')
hline('metal3', Y_VIN, vx, xa, 1.0)
for x0 in (vx, xa):                           # one 0.8 x 0.8 via3 area: magic makes the cut array
    box(x0 - 0.5, Y_VIN - 0.5, x0 + 0.5, Y_VIN + 0.5, 'metal3', 'metal4')
    box(x0 - 0.4, Y_VIN - 0.4, x0 + 0.4, Y_VIN + 0.4, 'via3')
vline('metal4', xa, 0.0, Y_VIN + 0.5, 1.0)

# ---- tie cells ----
xs = []
for pin, kind in TIES:
    xp = top_pin_x(PIN[pin])
    ox, oy = TIE_OUT[kind]
    cx = xp - ox
    for cell, x0 in (('filltie', cx - 1.12), (kind, cx)):
        P(f'B {x0:.3f} {TY} {x0:.3f} {TY}')
        P(f'getcell gf180mcu_fd_sc_mcu7t5v0__{cell} child 0 0 parent {x0:.3f}um {TY}um')
        P('select clear')
    xs += [cx - 1.12, cx + 2.24]
    stack(xp, TY + oy)
    vline('metal4', xp, TY + oy, TILE_H, 0.3)
# rails: VSS to the VGND stripe, VDD to the VDPWR stripe
x_lo, x_hi = min(xs), max(xs)
box(x_lo, TY - 0.3, max(x_hi, stripes['VGND'] + 1.0), TY + 0.3, 'metal1')
box(x_lo, TY + 3.62, stripes['VDPWR'] + 1.0, TY + 4.22, 'metal1')
stack(stripes['VGND'], TY)
stack(stripes['VDPWR'], TY + 3.92)

P('select clear')
P(f'save {TOP}')
open(os.path.join(HERE, 'specs', 'top.tcl'), 'w').write('\n'.join(L) + '\n')
print(f'top.tcl: {len(L)} lines; stripes VGND x {stripes["VGND"]:.2f}, VDPWR x {stripes["VDPWR"]:.2f}')
