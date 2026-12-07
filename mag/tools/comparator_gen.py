#!/usr/bin/env python3
"""Hand-placed StrongARM comparator layout (gf180mcuD, magic), symmetric about x = 0.

Floorplan, bottom to top (all um):
  M_CAP (4 x W16/L4 nfet cap on inn) | vss rail | tail (clk, 2 fingers)
  input pair as a CROSS-QUAD:  row1 (top)    [dip] M1 [t] M2 [dim]
                               row2 (bottom) [dim] M2 [t] M1 [dip]
  M3 / M4 (cross-coupled nmos) | M6 / M5 (cross-coupled pmos, 2 fingers)
  reset pmos  [dip] M9 [vdd] M7 [outp]  ...  [outn] M8 [vdd] M10 [dim] | vdd rail
Layers: metal1 local, metal2 = dip/dim crossovers + latch crossover + clk,
metal3 = inp/inn gate crossovers.
Usage: comparator_gen.py out.tcl
"""
import sys

L = []
P = L.append
CW, CG, DE = 0.23, 0.145, 0.065          # contact width, contact-to-gate, diffusion past contact


def box(x1, y1, x2, y2, *layers):
    P(f'B {x1:.3f} {y1:.3f} {x2:.3f} {y2:.3f}' + ''.join(f' ; paint {l}' for l in layers))


def strip(xl, y0, W, Ls, typ):
    """Diffusion strip from x = xl with gates of lengths Ls; contacts + metal1 straps on every column.
    Returns (column centres, gate x-ranges)."""
    cols, gates = [], []
    x = xl + DE + CW / 2
    cols.append(x)
    gx = xl + 0.44
    for Lg in Ls:
        gates.append((gx, gx + Lg))
        x = gx + Lg + CG + CW / 2
        cols.append(x)
        gx = gx + Lg + 0.52
    xr = cols[-1] + CW / 2 + DE
    box(xl, y0, xr, y0 + W, 'ndiff' if typ == 'n' else 'pdiff')
    for c in cols:
        box(c - CW / 2, y0 + DE, c + CW / 2, y0 + W - DE, 'ndc' if typ == 'n' else 'pdc')
        box(c - CW / 2, y0 + 0.005, c + CW / 2, y0 + W - 0.005, 'metal1')
    return cols, gates


def m1(x1, y1, x2, y2): box(x1, y1, x2, y2, 'metal1')
def m2(x1, y1, x2, y2): box(x1, y1, x2, y2, 'metal2')
def m3(x1, y1, x2, y2): box(x1, y1, x2, y2, 'metal3')
def poly(x1, y1, x2, y2): box(x1, y1, x2, y2, 'poly')
def vline(layer, x, y1, y2, w=0.28): box(x - w / 2, min(y1, y2) - w / 2, x + w / 2, max(y1, y2) + w / 2, layer)
def hline(layer, y, x1, x2, w=0.28): box(min(x1, x2) - w / 2, y - w / 2, max(x1, x2) + w / 2, y + w / 2, layer)


def v1(x, y):
    box(x - 0.19, y - 0.19, x + 0.19, y + 0.19, 'metal1', 'metal2')
    box(x - 0.13, y - 0.13, x + 0.13, y + 0.13, 'via1')


def v2(x, y):
    box(x - 0.19, y - 0.19, x + 0.19, y + 0.19, 'metal2', 'metal3')
    box(x - 0.14, y - 0.14, x + 0.14, y + 0.14, 'via2')


def pc(x, y, narrow=False):
    """poly contact centred at (x, y); poly under it must already exist.
    Adds a 0.38 x 0.38 metal1 pad, or a narrow 0.23 x 0.63 one (for tight spots)."""
    box(x - 0.115, y - 0.115, x + 0.115, y + 0.115, 'pc')
    if narrow:
        box(x - 0.115, y - 0.315, x + 0.115, y + 0.315, 'metal1')
    else:
        box(x - 0.19, y - 0.19, x + 0.19, y + 0.19, 'metal1')


def label(name, layer, x1, y1, x2, y2):
    P(f'B {x1:.3f} {y1:.3f} {x2:.3f} {y2:.3f}')
    P(f'label {name} FreeSans 0.2um 0 0 0 c {layer}')
    P('port make')


def main(out):
    P('proc B {x1 y1 x2 y2} { box ${x1}um ${y1}um ${x2}um ${y2}um }')
    P('load comparator')

    # ------------------------------------------------ input pair, cross-quad (L = 0.5, W = 2 per device)
    LP = 0.5
    c2, g2 = strip(-1.2, 0.0, 2.0, [LP, LP], 'n')     # row2: [dim] M2 [t] M1 [dip]
    c1, g1 = strip(-1.2, 3.0, 2.0, [LP, LP], 'n')     # row1: [dip] M1 [t] M2 [dim]
    # gates: row1 up to contacts above, row2 down to contacts below
    for (a, b) in g1:
        poly(a, 2.7, b, 5.52)
        pc((a + b) / 2, 5.315, narrow=True)
    for (a, b) in g2:
        poly(a, -0.52, b, 2.3)
        pc((a + b) / 2, -0.315, narrow=True)
    # t: one vertical metal1 strap through both rows down to the tail
    m1(-0.115, -2.205, 0.115, 4.995)
    # row1 drains go straight up to M3 / M4 sources (y 10.2)
    m1(-1.135, 3.005, -0.905, 10.195)      # dip
    m1(0.905, 3.005, 1.135, 10.195)        # dim
    # row2 drains: via1 -> metal2 out to x = +-2, up, and back over row1 (no crossings)
    v1(-1.02, 1.0); hline('metal2', 1.0, -1.02, -2.0); vline('metal2', -2.0, 1.0, 6.0)   # dim (row2 left)
    hline('metal2', 6.0, -2.0, 1.10); v1(1.10, 6.0)                                       # -> row1 right (dim)
    v1(1.02, 1.0); hline('metal2', 1.0, 1.02, 2.0); vline('metal2', 2.0, 1.0, 6.8)       # dip (row2 right)
    hline('metal2', 6.8, 2.0, -1.10); v1(-1.10, 6.8)                                      # -> row1 left (dip)
    # gate crossovers in metal3.  row1: left gate = M1 = inp, right = M2 = inn
    for s, net in ((-1, 'inp'), (1, 'inn')):
        gx = s * 0.51
        m1(gx - 0.115, 5.145, gx + 0.115, 7.6)
        v1(s * 0.40, 7.6); v2(s * 0.40, 7.6)
        hline('metal3', 7.6, s * 0.40, s * 2.8)
        vline('metal3', s * 2.8, 7.6, {-1: -0.9, 1: -1.7}[s])
    # row2: right gate = M1 = inp (via at y -0.9), left gate = M2 = inn (via at y -1.7)
    m1(0.395, -0.9, 0.625, -0.145); m1(0.395, -1.04, 1.3, -0.76)
    v1(1.3, -0.9); v2(1.3, -0.9); hline('metal3', -0.9, 1.3, -2.8)
    m1(-0.625, -1.7, -0.395, -0.145); m1(-1.3, -1.84, -0.395, -1.56)
    v1(-1.3, -1.7); v2(-1.3, -1.7); hline('metal3', -1.7, -1.3, 2.8)

    # ------------------------------------------------ tail (clk), L = 0.28, 2 fingers of 2 um
    ct, gt = strip(-0.98, -4.2, 2.0, [0.28, 0.28], 'n')   # [vss] g [t] g [vss]
    for (a, b) in gt:
        poly(a, -4.86, b, -1.9)
    poly(-1.6, -4.86, gt[1][1], -4.5)                    # clk bar below the tail
    pc(-1.42, -4.68)
    hline('metal1', -4.68, -1.42, -4.3); v1(-4.3, -4.68)
    vline('metal2', -4.3, -23.3, 16.78)                  # clk: exit at the bottom, up the left side to the reset gates
    for c in (ct[0], ct[2]):
        m1(c - 0.115, -5.5, c + 0.115, -4.195)           # vss straps to the rail
    # vss rail + p-tap
    box(-8.5, -6.0, 8.5, -5.5, 'psubdiff')
    box(-8.435, -5.935, 8.435, -5.565, 'psc')
    m1(-9.0, -6.0, 9.44, -5.5)                           # rail metal covers all 5 cap columns

    # ------------------------------------------------ M3 / M4 (nmos, L 0.28, W 2) at y 8.2..10.2
    c3, g3 = strip(-2.0, 8.2, 2.0, [0.28], 'n')          # [outp -1.82] M3 [dip -1.02]
    c4, g4 = strip(0.84, 8.2, 2.0, [0.28], 'n')          # [dim 1.02] M4 [outn 1.82]
    # ------------------------------------------------ M6 / M5 (pmos, 2 fingers of 2 um) at y 12.4..14.4
    c6, g6 = strip(-2.8, 12.4, 2.0, [0.28, 0.28], 'p')   # [vdd -2.62] M6 [outp -1.82] M6 [vdd -1.02]
    c5, g5 = strip(0.84, 12.4, 2.0, [0.28, 0.28], 'p')   # [vdd 1.02] M5 [outn 1.82] M5 [vdd 2.62]
    # left inverter (M3 + M6), gate = outn: shared gate strip + bar with contact at x -0.62 (y 10.68)
    poly(g3[0][0], 7.9, g3[0][1], 14.7)                  # M3 gate continues as M6 right gate
    poly(g6[0][0], 10.5, g6[0][1], 14.7)                 # M6 left gate
    poly(g6[0][0], 10.5, -0.44, 10.86)                   # bar
    pc(-0.62, 10.68)
    # right inverter (M4 + M5), gate = outp: bar with contact at x +0.62 (y 11.48)
    poly(g4[0][0], 7.9, g4[0][1], 14.7)
    poly(g5[1][0], 11.3, g5[1][1], 14.7)
    poly(0.44, 11.3, g5[1][1], 11.66)
    pc(0.62, 11.48)
    # outputs: outp strap x -1.82, outn strap x +1.82, from M3/M4 up to the reset devices
    m1(-1.935, 8.205, -1.705, 16.295)
    m1(1.705, 8.205, 1.935, 16.295)
    # latch cross-coupling: left gate (outn) -> metal2 -> outn strap; right gate (outp) -> metal1 -> outp strap
    v1(-0.62, 10.68); hline('metal2', 10.68, -0.62, 1.82); v1(1.82, 10.68)
    hline('metal1', 11.48, 0.62, -1.82)
    for x in (-1.82, 1.82):                              # outp / outn exits at the top (ports)
        v1(x, 13.4); vline('metal2', x, 13.4, 18.1)
    # pmos sources to the vdd rail
    for x in (-2.62, -1.02, 1.02, 2.62):
        m1(x - 0.115, 12.405, x + 0.115, 17.4)
    # n-well
    box(-4.1, 11.0, 4.1, 18.1, 'nwell')

    # ------------------------------------------------ reset pmos (W 1, clk) at y 15.3..16.3
    cl, gl = strip(-3.6, 15.3, 1.0, [0.28, 0.28], 'p')   # [dip -3.42] M9 [vdd -2.62] M7 [outp -1.82]
    cr, gr = strip(1.64, 15.3, 1.0, [0.28, 0.28], 'p')   # [outn 1.82] M8 [vdd 2.62] M10 [dim 3.42]
    for (a, b) in gl + gr:
        poly(a, 15.0, b, 16.6)
    poly(gl[0][0], 16.6, gr[1][1], 16.96)                # clk bar over all four
    pc(0.0, 16.78)
    v1(0.0, 16.78); v2(0.0, 16.78); v2(-4.3, 16.78)
    hline('metal3', 16.78, 0.0, -4.3)                    # metal3: hops over the outp exit (metal2, x -1.82)
    # dip / dim to the reset drains (metal2, symmetric)
    v1(-1.02, 9.2); hline('metal2', 9.2, -1.02, -3.42); vline('metal2', -3.42, 9.2, 15.8); v1(-3.42, 15.8)
    v1(1.02, 9.2); hline('metal2', 9.2, 1.02, 3.42); vline('metal2', 3.42, 9.2, 15.8); v1(3.42, 15.8)
    # vdd rail + n-tap
    box(-3.9, 17.4, 3.9, 17.9, 'nsubdiff')
    box(-3.835, 17.465, 3.835, 17.835, 'nsc')
    m1(-3.9, 17.4, 3.9, 17.9)

    # ------------------------------------------------ M_CAP: 4 fingers of nfet W 16 / L 4 (gate inn, D/S/B vss)
    # short fingers: the channel RC of one 16 um long gate (~1 ns) is too slow for the 0.3 ns kick.
    # xl = -9.0 puts the 2nd contact column (vss) exactly under the clk wire (x -4.3): clk is shielded from the tap.
    cc, gc = strip(-9.0, -23.0, 16.0, [4.0, 4.0, 4.0, 4.0], 'n')     # columns -8.82 -4.30 0.22 4.74 9.26
    for c in cc:
        m1(c - 0.115, -22.995, c + 0.115, -5.5)                         # every column (vss) up to the rail
    for (a, b) in gc:
        poly(a, -23.3, b, -6.4)
    poly(gc[0][0], -6.78, gc[-1][1], -6.4)                              # bar joining the 4 gates
    pc(2.8, -6.59)
    v1(2.8, -6.59); v2(2.8, -6.59)
    vline('metal3', 2.8, -23.3, -1.7)                    # inn: cap gate + exit at the bottom
    vline('metal3', -2.8, -23.3, -0.9)                   # inp: exit at the bottom

    # ------------------------------------------------ ports
    label('inp', 'metal3', -2.94, -23.3, -2.66, -22.3)
    label('inn', 'metal3', 2.66, -23.3, 2.94, -22.3)
    label('outp', 'metal2', -1.96, 17.4, -1.68, 18.1)
    label('outn', 'metal2', 1.68, 17.4, 1.96, 18.1)
    label('clk', 'metal2', -4.44, -23.3, -4.16, -22.3)
    label('vdd', 'metal1', -3.9, 17.4, 3.9, 17.9)
    label('vss', 'metal1', -8.5, -6.0, 8.5, -5.5)
    P('select clear')
    P('save comparator')
    open(out, 'w').write('\n'.join(L) + '\n')


if __name__ == '__main__':
    main(sys.argv[1])
