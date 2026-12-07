#!/usr/bin/env python3
"""One ADC slice: comparator + digital row (2 buffers + SR latch) above it.

  y 20.5+  digital row 'slice_row' (rowroute): [bp buffer][bn buffer][nand2][nand2][buffer]
           op/on come up from the comparator on metal2 risers, th leaves at the top (metal2)
  y 0      comparator (origin of the slice in y), centre at x = CX
  y -23.3  bottom edge: vin (metal3), tap (metal3), clk (metal2) exits
The slice is P = 22.9 um wide; rails run to both edges so slices abut into one array.
Usage: slice_gen.py   (writes tools/specs/slice_row.tcl and tools/specs/slice.tcl)
"""
import os, sys
sys.path.insert(0, os.path.dirname(__file__))
import rowroute

CX, Y0 = 8.82, 20.5            # comparator centre x, digital row origin y
OUT_TOP = 18.1                 # comparator outp/outn metal2 exits end here (+0.14)

ROW_SPEC = dict(
    CELL='slice_row',
    ROW=[('xbp', 'buffer', {'in': 'op', 'out': 's'}),
         ('xbn', 'buffer', {'in': 'on', 'out': 'r'}),
         ('x1', 'nand2', {'b': 'qb', 'a': 's', 'out': 'qint'}),
         ('x2', 'nand2', {'b': 'r', 'a': 'qint', 'out': 'qb'}),
         ('x3', 'buffer', {'in': 'qint', 'out': 'th'})],
    PORTS=['op', 'on', 'th'])


def build():
    pins = rowroute.pin_xs(ROW_SPEC['ROW'])
    xth = pins[('x3', 'out')]
    ROW_SPEC['RISERS'] = {'op': [(CX - 1.82, OUT_TOP - 0.2 - Y0)],
                          'on': [(CX + 1.82, OUT_TOP - 0.2 - Y0)],
                          'th': [(xth, 'top')]}
    rl, info = rowroute.build(ROW_SPEC)
    P_ = info['width']
    L = []
    P = L.append

    def box(x1, y1, x2, y2, *layers):
        P(f'B {x1:.3f} {y1:.3f} {x2:.3f} {y2:.3f}' + ''.join(f' ; paint {l}' for l in layers))

    def v1(x, y):
        box(x - 0.19, y - 0.19, x + 0.19, y + 0.19, 'metal1', 'metal2')
        box(x - 0.13, y - 0.13, x + 0.13, y + 0.13, 'via1')

    def label(name, layer, x1, y1, x2, y2):
        box(x1, y1, x2, y2, layer)
        P(f'label {name} FreeSans 0.2um 0 0 0 c {layer}')
        P('port make')

    P('proc B {x1 y1 x2 y2} { box ${x1}um ${y1}um ${x2}um ${y2}um }')
    P('load slice')
    P(f'B {CX} 0 {CX} 0'); P(f'getcell comparator child 0 0 parent {CX}um 0'); P('select clear')
    P(f'B 0 {Y0} 0 {Y0}'); P(f'getcell slice_row child 0 0 parent 0 {Y0}um'); P('select clear')
    # comparator rails out to the slice edges
    box(0, -6.0, P_, -5.5, 'metal1')
    box(0, 17.4, P_, 17.9, 'metal1')
    # half rail-bridges at both edges of the digital row (two abutting slices make a full bridge)
    (vdd_l, vdd_r), (vss_l, vss_r) = info['rails']['vdd'], info['rails']['vss']
    for x1, x2, vd, vs in ((0, 0.2, vdd_l, vss_l), (P_ - 0.2, P_, vdd_r, vss_r)):
        box(x1, Y0 + vd[0], x2, Y0 + vd[1], 'metal1', 'nsubdiff')     # rail + n-tap run to the edge
        # n-well 0.3 past the slice edge so the outermost slices keep the 0.12 well-over-tap (DF.4a/4d)
        box(x1 - 0.3 if x1 == 0 else x1, Y0 + vd[0] - 0.2, x2 + 0.3 if x2 == P_ else x2, Y0 + vd[1] + 0.2, 'nwell')
        box(x1, Y0 + vs[0], x2, Y0 + vs[1], 'metal1')
    # power straps (metal2): comparator vdd rail -> row vdd rail, comparator vss rail -> row vss rail
    xv, xs = 2.5, CX + 6.0
    v1(xv, 17.65); v1(xv, Y0 + 5.35); box(xv - 0.14, 17.65, xv + 0.14, Y0 + 5.35, 'metal2')
    v1(xs, -5.75); v1(xs, Y0 - 0.95); box(xs - 0.14, -5.75, xs + 0.14, Y0 - 0.95, 'metal2')
    # ports
    label('vin', 'metal3', CX - 2.94, -23.3, CX - 2.66, -22.3)
    label('tap', 'metal3', CX + 2.66, -23.3, CX + 2.94, -22.3)
    label('clk', 'metal2', CX - 4.44, -23.3, CX - 4.16, -22.3)
    yt = Y0 + info['ytop']
    label('th', 'metal2', xth - 0.14, yt - 0.6, xth + 0.14, yt + 0.14)
    label('vdd', 'metal1', 0, 17.4, 2.0, 17.9)
    label('vss', 'metal1', 0, -6.0, 2.0, -5.5)
    P('select clear')
    P('save slice')
    here = os.path.dirname(os.path.abspath(__file__))
    open(os.path.join(here, 'specs', 'slice_row.tcl'), 'w').write('\n'.join(rl) + '\n')
    open(os.path.join(here, 'specs', 'slice.tcl'), 'w').write('\n'.join(L) + '\n')
    return dict(P=P_, CX=CX, Y0=Y0, top=yt + 0.14, xth=xth, bottom=-23.3)


if __name__ == '__main__':
    print(build())
