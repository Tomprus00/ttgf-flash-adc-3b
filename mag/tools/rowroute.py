#!/usr/bin/env python3
"""Row placer + channel router for the small digital cells of the flash ADC.

Places standard-ish cells (inv, nand2, buffer, inv6) left to right with their
n-wells touching, joins the vss/vdd rails with metal1 at every cell boundary,
and routes every signal net as: via1 on the pin -> metal2 stub straight up ->
via2 -> metal3 horizontal track in a channel above the row.  Module ports are
labelled on their metal3 track (signals) or on the first cell's rail (vdd/vss).

Usage:  rowroute.py <spec.py> <out.tcl>
The spec file defines CELL (name), ROW (list of (instance, celltype, {pin: net}))
and PORTS (list of net names that are module pins, in any order).
Optional RISERS = {net: [(x, y_end), ...]}: extra metal2 lines from the net's metal3
track straight to y_end (a number, or 'top' = 0.6 above the highest track).  Used to
bring a signal in from outside the row (from below) or to take it out (above / below).
"""
import sys

# cell library: n-well x extent (cells abut on it), rail y ranges, pin landing points
LIB = {
    'inv':    dict(xl=-1.2, xr=1.5, vdd=(5.1, 5.6), vss=(-1.2, -0.7),
                   pins={'in': (-0.42, 1.70), 'out': (0.54, 3.00)}),
    'nand2':  dict(xl=-1.2, xr=2.3, vdd=(6.3, 6.8), vss=(-1.2, -0.7),
                   pins={'b': (-0.42, 3.10), 'a': (1.50, 3.10), 'out': (0.54, 4.20)}),
    'buffer': dict(xl=-1.2, xr=4.1, vdd=(5.1, 5.6), vss=(-1.2, -0.7),
                   pins={'in': (-0.42, 1.70), 'out': (3.14, 3.00)}),
    'inv6':   dict(xl=-1.2, xr=3.8, vdd=(8.2, 8.7), vss=(-1.2, -0.7),
                   pins={'in': (-0.42, 4.02), 'out': (1.34, 3.40)}),
}
RAIL_INSET = 0.2          # rails/taps stop 0.2 um inside the n-well edge
TRACK_PITCH = 0.8         # metal3 track pitch
STUB_MIN_DX = 0.66        # min centre distance of two stubs (0.38 pad + 0.28 space)
TRACK_GAP = 1.0           # min gap between two nets sharing a track


def place(row):
    """x origin of every cell (n-wells touching, first n-well edge at x = 0)."""
    x, placed = 0.0, []
    for inst, ct, conn in row:
        c = LIB[ct]
        ox = x - c['xl']
        placed.append((inst, ct, conn, ox))
        x = ox + c['xr']
    return placed, x


def pin_xs(row):
    placed, _ = place(row)
    return {(inst, pin): ox + LIB[ct]['pins'][pin][0] for inst, ct, conn, ox in placed for pin in conn}


def main(spec_file, out_file):
    spec = {}
    exec(open(spec_file).read(), spec)
    L, info = build(spec)
    open(out_file, 'w').write('\n'.join(L) + '\n')
    print(info['summary'])


def build(spec):
    cell, row, ports = spec['CELL'], spec['ROW'], spec['PORTS']
    risers = spec.get('RISERS', {})
    L = []
    P = L.append
    P('proc B {x1 y1 x2 y2} { box ${x1}um ${y1}um ${x2}um ${y2}um }')
    P('proc V1 {x y} { B [expr {$x-0.19}] [expr {$y-0.19}] [expr {$x+0.19}] [expr {$y+0.19}]; paint metal1; paint metal2;'
      ' B [expr {$x-0.13}] [expr {$y-0.13}] [expr {$x+0.13}] [expr {$y+0.13}]; paint via1 }')
    P('proc V2 {x y} { B [expr {$x-0.19}] [expr {$y-0.19}] [expr {$x+0.19}] [expr {$y+0.19}]; paint metal2; paint metal3;'
      ' B [expr {$x-0.14}] [expr {$y-0.14}] [expr {$x+0.14}] [expr {$y+0.14}]; paint via2 }')
    P(f'load {cell}')

    # ---- placement: n-wells touching ----
    x = 0.0
    placed = []
    for inst, ct, conn in row:
        c = LIB[ct]
        ox = x - c['xl']                      # origin so that the n-well's left edge is at x
        placed.append((inst, ct, conn, ox))
        P(f'B {ox:.3f} 0 {ox:.3f} 0')
        P(f'getcell {ct} child 0 0 parent {ox:.3f}um 0')
        P('select clear')
        x = ox + c['xr']
    top_metal = max(LIB[ct]['vdd'][1] for _, ct, _, _ in placed)

    # ---- rails: metal1 bridges at every boundary ----
    for (i1, c1, _, o1), (i2, c2, _, o2) in zip(placed, placed[1:]):
        xb = o1 + LIB[c1]['xr']
        for r in ('vdd', 'vss'):
            y1 = min(LIB[c1][r][0], LIB[c2][r][0]); y2 = max(LIB[c1][r][1], LIB[c2][r][1])
            P(f'B {xb - RAIL_INSET:.3f} {y1} {xb + RAIL_INSET:.3f} {y2} ; paint metal1')
            if r == 'vdd':
                # n-tap bridge: the n+ implants of two taps 0.4 apart are only 0.08 apart (KLayout NP.2
                # needs 0.4), so join the taps into one.  Taps sit under the vdd rails.  n-well around it.
                P(f'B {xb - 0.45:.3f} {y1 - 0.2:.3f} {xb + 0.45:.3f} {y2 + 0.2:.3f} ; paint nwell')
                P(f'B {xb - RAIL_INSET:.3f} {y1} {xb + RAIL_INSET:.3f} {y2} ; paint nsubdiff')

    # ---- collect pins per net ----
    nets = {}
    for inst, ct, conn, ox in placed:
        for pin, net in conn.items():
            if net in ('vdd', 'vss'):
                continue
            px, py = LIB[ct]['pins'][pin]
            nets.setdefault(net, []).append((ox + px, py))
    for n, rl in risers.items():
        for rx, _ in rl:
            nets.setdefault(n, []).append((rx, None))       # None = riser, no via1
    allx = sorted((px, n) for n, pl in nets.items() for px, _ in pl)
    for (a, na), (b, nb) in zip(allx, allx[1:]):
        assert b - a >= STUB_MIN_DX - 1e-9 or (na == nb and abs(b - a) < 1e-9), \
            f'stubs too close at x={a:.2f} ({na}) / {b:.2f} ({nb})'

    # ---- track assignment (left-edge interval packing) ----
    order = sorted(nets, key=lambda n: min(p[0] for p in nets[n]))
    tracks = []                       # list of right-end x of the last net in each track
    net_track = {}
    for n in order:
        lo = min(p[0] for p in nets[n]); hi = max(p[0] for p in nets[n])
        for t, end in enumerate(tracks):
            if lo - end >= TRACK_GAP:
                tracks[t] = hi; net_track[n] = t; break
        else:
            tracks.append(hi); net_track[n] = len(tracks) - 1
    y0 = top_metal + 0.9
    ytop = y0 + (len(tracks) - 1) * TRACK_PITCH + 0.6
    track_y = {n: y0 + net_track[n] * TRACK_PITCH for n in order}

    for n in order:
        ty = track_y[n]
        xs = [p[0] for p in nets[n]]
        for px, py in nets[n]:
            if py is None:                                   # riser
                ye = ytop if any(r[0] == px and r[1] == 'top' for r in risers[n]) else \
                    [r[1] for r in risers[n] if r[0] == px][0]
                P(f'B {px - 0.14:.3f} {min(ty, ye) - 0.14:.3f} {px + 0.14:.3f} {max(ty, ye) + 0.14:.3f} ; paint metal2')
                P(f'V2 {px:.3f} {ty:.3f}')
                continue
            P(f'V1 {px:.3f} {py:.3f}')
            P(f'B {px - 0.14:.3f} {py:.3f} {px + 0.14:.3f} {ty:.3f} ; paint metal2')
            P(f'V2 {px:.3f} {ty:.3f}')
        P(f'B {min(xs) - 0.19:.3f} {ty - 0.14:.3f} {max(xs) + 0.19:.3f} {ty + 0.14:.3f} ; paint metal3')
        if n in ports:
            P(f'B {min(xs) - 0.19:.3f} {ty - 0.14:.3f} {max(xs) + 0.19:.3f} {ty + 0.14:.3f}')
            P(f'label {n} FreeSans 0.2um 0 0 0 c metal3')
            P('port make')

    # ---- vdd / vss ports on the first cell's rails ----
    inst, ct, conn, ox = placed[0]
    c = LIB[ct]
    for r in ('vdd', 'vss'):
        y1, y2 = c[r]
        P(f'B {ox + c["xl"] + RAIL_INSET:.3f} {y1} {ox + c["xr"] - RAIL_INSET:.3f} {y2} ; paint metal1')
        P(f'label {r} FreeSans 0.2um 0 0 0 c metal1')
        P('port make')
    P('select clear')
    P(f'save {cell}')
    info = dict(width=x, ytop=ytop, track_y=track_y,
                span={n: (min(p[0] for p in nets[n]), max(p[0] for p in nets[n])) for n in nets},
                pins={(i, p): ox + LIB[ct]['pins'][p][0] for i, ct, conn, ox in placed for p in conn},
                rails={r: (LIB[placed[0][1]][r], LIB[placed[-1][1]][r]) for r in ('vdd', 'vss')},
                summary=f'{cell}: {len(placed)} cells, {len(nets)} nets, {len(tracks)} tracks, '
                        f'width {x:.2f} um, channel top {ytop - 0.46:.2f} um')
    return L, info


if __name__ == '__main__':
    main(sys.argv[1], sys.argv[2])
