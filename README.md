![](../../workflows/gds/badge.svg) ![](../../workflows/docs/badge.svg)

# 3-bit flash ADC — Tiny Tapeout, GF180 (gf180mcuD), 1x2 analog tile

- [Project documentation (how it works, how to test)](docs/info.md)
- Design journal with all decisions and figures: [docs/design/FLASH_ADC_JOURNAL.md](docs/design/FLASH_ADC_JOURNAL.md)

7 clocked StrongARM comparators against an on-chip ratiometric resistor string (thresholds VDD·(10+k)/30, k = 1…7, LSB = VDD/30 = 110 mV at 3.3 V), SR latches, NAND thermometer-to-binary encoder. One analog pin: `ua[0]` = VIN. Outputs: `uo_out[2:0]` = binary code, `uio_out[6:0]` = thermometer code.

## Verification

| check | result |
|---|---|
| Schematic sim, 5 PVT corners (tt, ss 85 °C 3.0 V, ff 0 °C 3.6 V, ss 0 °C, ff 85 °C) | 0 real errors in 38 conversions each |
| Comparator mismatch Monte Carlo | 3σ offset ≤ 23 mV (0.2 LSB) |
| Magic DRC / LVS (full chip) | 0 / circuits match uniquely (353 devices) |
| KLayout GF180 DRC + antenna (TT-pinned PDK) | 0 / 0 |
| Tiny Tapeout precheck (run locally) | all checks pass |
| Post-layout (C + coupling C extracted), 5 corners | every code works; layout adds a common comparator offset of +7 mV (tt) to +13 mV (ff), i.e. all thresholds shift up together by ≈ 0.1 LSB (no missing codes, no added DNL/INL) |

## Repository layout

- `gds/`, `lef/`, `src/project.v`, `info.yaml`, `docs/info.md` — Tiny Tapeout deliverables
- `xschem/` — schematics and testbenches
- `mag/` — magic layouts; `mag/tools/` holds the Python generators (`comparator_gen.py`, `slice_gen.py`, `flash_core_gen.py`, `rowroute.py`, `top_gen.py`) and `build_top.sh` (rebuild + DRC + LVS + GDS/LEF)
- `sim/` — SPICE testbenches, `sim/corners_refdiv/` (schematic corners), `sim/pex/` (extracted netlist + post-layout corners)
- `docs/design/` — journal, layout guides, comparator review and flash_core briefing (PDF)

## What is Tiny Tapeout?

Tiny Tapeout is an educational project that makes it easier and cheaper than ever to get designs manufactured on a real chip. See https://tinytapeout.com and the [analog specs](https://tinytapeout.com/specs/analog/).
