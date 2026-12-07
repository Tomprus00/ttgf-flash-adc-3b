# Tiny Tapeout GF180 (gf180mcuD) constraints for the flash ADC

Every step (xschem, ngspice, magic/KLayout layout, DRC, LVS, GDS export) must respect these.
Sources were re-read on 2026-12-01.

## Sources
- [S1] `TinyTapeout/tt-support-tools` `precheck/tech_data.py` (main): the checks TT's precheck runs.
- [S2] `TinyTapeout/ttgf-analog-template` (main): `info.yaml`, `.github/workflows/gds.yaml`.
- [S3] https://tinytapeout.com/specs/analog/
- [S4] PDK files in the container: `/foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice`, xschem symbols.

## Layers / metal stack
- **Metal5 and Metal5_Label are forbidden** for gf180mcuD [S1 `forbidden_layers`]. Highest usable metal = **Metal4**.
- MIM capacitors (top plate reached through Via4/Metal5) are therefore **not usable**.
  Don't place `cap_mim_*` symbols. Capacitors, if needed, = MOS capacitors (`cap_nmos_03v3_b`, `cap_pmos_03v3`, ...).
- The GDS may contain only layers in `valid_layers_gf180mcuD` [S1].
- Boundary layer: `PR_bndry` [S1 `boundary_layer`].

## Pins and power
- Power pins (VDPWR, VGND): **vertical Metal4 stripes, min width 0.8 µm** [S1 `power_pins_layer`, `power_pins_min_width`].
  They must start within the bottom 10 µm of the module and extend at least to its top 10 µm [S3].
- Analog pins `ua[n]`: on **Metal4**, reached with **Via3** [S1 `analog_pin_rects`]. Their positions come from the TT GF template DEF.
- VDPWR = **3.3 V** for GF [S2 `info.yaml`]. VAPWR is optional and needs `uses_vapwr: true`.
- Analog pad path: < 500 Ω, < 5 pF, max 4 mA. **These figures are listed under a sky130A heading [S3] and are not confirmed for GF180**,
  so treat them as an approximate guide.
- Unused `uo_out`, `uio_out`, `uio_oe` must be tied to GND [S3].

## Capacitors in simulation
- The PDK MOS capacitors (`cap_nmos_03v3`, `cap_pmos_03v3`, `_06v0`, `_b`) do **not** simulate in ngspice-47 (IIC-OSIC-TOOLS 2026.10):
  `unknown parameter (e9)` when ngspice expands their voltage-dependent `c='…tanh(v(1,2))…'` capacitor. This is an ngspice-47 regression; ngspice-46 works.
  Reference: https://github.com/2AMLogic/gf180-pll/issues/153 (same error; fixed there by pinning ngspice-46). No `.options`, ngbehavior or prefix workaround was found.
- **Our choice:** use `nfet_03v3` as the capacitor (gate = node; D, S, B = vss). W = L = 16 µm ≈ 1.01 pF at 1.2–1.9 V. It's the same physical structure, uses the BSIM model, and LVS sees it as a normal transistor.

## Current limits (GF180 design manual, gf180mcu-pdk.readthedocs.io)
- Poly resistors: **max 1 mA per µm of resistor width** (PRES.8 / LRES.8 / HRES.11, sections 10.1–10.3).
- Metal1…Metal(top−1) electromigration, per µm of drawn width (Table 14.3, section 14.2):
  unidirectional DC 2.09 mA/µm at 85 °C, **1 mA/µm at 110 °C**; bidirectional 1.5 mA/µm at 110 °C.
- TT analog pin: max 4 mA, < 500 Ω (sky130 figure [S3]; not confirmed for GF).
- Ladder design note: pad resistance × ladder current = reference error, so keep ladder current ≈ 10 µA.

## Tile and pin positions (1x2 analog tile, verified 2026-12-07)
Source: `TinyTapeout/tt-support-tools` `tech/gf180mcuD/def/analog/tt_analog_1x2.def` (UNITS 2000/µm).
- Die area **346.64 × 325.36 µm**.
- `clk` on the **top edge, far right** (x = 331.2 µm). `ena`, `ui_in[*]` also top right.
- `ua[0]` x = 327.3, `ua[1]` 283.6, `ua[2]` 240.0 µm, all on the **bottom edge** (ua pitch 43.7 µm, ua[7] furthest left).
- `uo_out[0..7]` on the top edge, x = 200.2 → 149.2 µm (7.28 µm pitch, uo_out[0] rightmost). `uio_out[0..7]` x = 142.0 → 91.0 µm, `uio_oe[0..7]` x = 83.7 → 32.8 µm. `ui_in[0..7]` x = 316.7 → 265.7 µm. (Corrected 2026-12-07: an earlier version divided the DEF coordinates by 1000 instead of 2000 for these pins.)
- Verified 2026-12-07: all 51 pins in `mag/tt_um_tomprus00_flash_adc_3b.mag` match `tt_analog_1x2.def` exactly (layer, position, size). TT precheck reads the same DEF (`precheck.py`: `{def_root}/analog/tt_analog_{tiles}.def`, used by `boundary_check` and the pin checks).
- Power stripes are **not** in the DEF (only declared as nets). Their x position is our choice; TT's script puts them at x = 1 and 4 µm by default. Rule: Metal4, ≥ 0.8 µm wide, from within the bottom 10 µm to within the top 10 µm (the script draws y = 5 → 320.36 µm).
- Floorplan consequence: ladder, VIN cap and comparators near the bottom right (analog pins); clock buffer, encoder and output drivers towards the top.
- Worst-case route length corner to corner ≈ 670 µm (≈ 100 fF, ≈ 120 Ω of metal: the wire RC delay is ~6 ps, only the capacitance matters).

## Project settings
- `tiles`: 1x2, 2x2, 3x2 or 4x2. `analog_pins`: 0 to 6. Pins are used in order from ua[0] [S2, S3].
- The GitHub Actions use `tt-gds-action/custom_gds|precheck|viewer@ttgf26c` with `pdk: gf180mcuD` [S2].

## Devices (our design choices, within the PDK)
- Use 3.3 V devices `nfet_03v3` / `pfet_03v3`: L ≥ 0.28 µm, W ≥ 0.22 µm [S4].
- Resistors: `ppolyf_u_1k` (1000 Ω/sq), `ppolyf_u_2k` (2000), `ppolyf_u_3k` (3000), `ppolyf_u` (350),
  `npolyf_u` (310) [S4 typical `rsh_*`].

## Flow checks to run before every push
1. xschem: only gf180mcuD symbols, no `cap_mim_*`.
2. Layout DRC with the gf180mcuD decks (magic + KLayout), plus a script check that the GDS has no Metal5/Via4 shapes.
3. LVS with netgen (gf180mcuD setup).
4. Run TT precheck locally (or in the GitHub Action) before submitting.
