# 3-bit flash ADC on Tiny Tapeout GF180: design journal

My notes on how we took my colleague's LTspice flash ADC and turned it into something that can go on a Tiny Tapeout GF180 (gf180mcuD) tile. I wrote this as I went, so it reads a bit like a diary: what we tried, what broke, why it broke and how we fixed it. Figures are in `docs/figures/`.

Last updated: 2026-12-07 (schematic finished, ready for layout)

---

## 0. Where things stand right now

- The schematic is done and frozen for layout: `xschem/tt_um_tomprus00_flash_adc_3b.sch` (Tiny Tapeout top) → `xschem/flash_core.sch` (the ADC).
- It converts correctly at typical and at the 4 corners we checked (see section 9).
- The comparator offset from mismatch is 3σ ≈ 22–23 mV (0.2 LSB) at every corner, which is fine.
- Power ≈ 81 µW at 10 MS/s (typical). Area: still to be measured in layout, the capacitors dominate (section 11).
- **Tomorrow: layout.**

---

## 1. Starting point

My colleague built a 3-bit flash ADC in LTspice with the PTM 180 nm models at 1.8 V. The original files are in OneDrive (`FLASH_ADC\`), which I treat as read-only. Working copies are in `ltspice_ref/`.

What's inside: an 8-resistor ladder (about 1 kΩ each), 7 StrongARM comparators with NMOS inputs, 7 SR latches (NAND-based) and a thermometer-to-binary encoder made of NAND/NOT gates.

The goal for me was three things:
1. go through the whole procedure myself (xschem → ngspice → layout), step by step;
2. end up with something usable and easy to debug on the bench;
3. get realistic power and area numbers for an ADC like the ones in my memristor-crossbar system.

## 2. The decisions we made first

- **Keep the NMOS-input StrongARM** (no switch to PMOS input). An NMOS input pair needs its inputs high enough to turn on (roughly ≥ 0.9–1 V on GF180), so we shifted the whole input range up by 0.5 V compared to my colleague's design.
- **Two references: VREFL = 1.1 V and VREFH = 2.0 V.** The ladder sits between them, so the 7 thresholds are 1.2125, 1.325, … , 1.8875 V. One step (1 LSB) = 0.9 V / 8 = **112.5 mV**.
  Two references are normal for flash ADCs: they set both ends of the range, and I can move them on the bench.
- **Uniform ladder** (8 equal resistors), not my colleague's tuned values.
- **3 analog pins:** `ua[0]` = VIN, `ua[1]` = VREFH, `ua[2]` = VREFL.
- **Everything flat in one schematic** (`flash_core.sch`). I didn't want a ladder symbol, I wanted to see the ladder right next to the comparators. Each "slice" = comparator + 2 buffers + SR latch, one per tap.

## 3. Building it in xschem

Cells (all on gf180mcuD 3.3 V devices, each with its own testbench): `inv`, `nand2`, `buffer`, `sr_latch`, `comparator` (StrongARM), `encoder`. Then `flash_core.sch` with the ladder, the 7 slices and the encoder, and `tb_flash.sch` as the testbench:
- VIN = slow ramp 1.0 → 2.1 V over 4 µs (so it sweeps all 8 codes and a bit beyond both ends),
- 100 ns clock (10 MS/s, the same rate as my colleague),
- `tools/flash_meas.py` checks every conversion against the ideal code and measures how much each tap moves.

Ladder resistors are `ppolyf_u_1k` (W = 2 µm). R ≈ 85 Ω + 506.6 Ω/µm · L, so L = 1.8 µm ≈ 1 kΩ and L = 19.6 µm ≈ 10 kΩ.

A note on reading codes vs time: because the ramp is linear (0.275 mV/ns), the time a code stays on screen is proportional to its voltage width. Ideal = 112.5 mV = 409 ns per code. That's how we read DNL off the plots (section 6).

## 4. Stage 1: 1 kΩ ladder like my colleague, and kickback

With 1 kΩ units like the original, **25 of 38 conversions were wrong**. The codes switched too early: code 1 ended at 0.77 µs instead of 1.18 µs, the code bands were 200/300/300/400/400/600 ns instead of 409 ns each.

**Why: kickback.** When clk rises, the tail transistor of the StrongARM pulls the common source node of the input pair (node `t`, the tail transistor's drain) from about 0.67 V (= gate − Vth) down to about 0.1 V in a fraction of a ns. That jump couples through the gate-source capacitance of the input transistor (~6 fF) straight into its gate. On the `inp` side the gate is VIN, an ideal source, so nothing happens. On the `inn` side the gate is a ladder tap, which only has ~15 fF of its own, so it dips by 190–330 mV for about 0.3 ns. That's exactly when the comparator is deciding, so it decides with the wrong reference.

![tap kickback](figures/fig_tap_kickback.png)

**Fix: a charge reservoir on every tap.** 1 pF from each tap to vss. The same charge now only moves the tap by ΔV ≈ 0.56 V × 6 fF / 1 pF ≈ 3 mV, and the ladder refills it with τ = R_th × C. Result: 1 of 38 wrong (and that one had VIN only 2.5 mV from a threshold).

We put the capacitor **inside the comparator** (`M_CAP`, on `inn`), so every slice carries its own.

**Side story, the capacitor model:** the PDK MOS capacitors (`cap_nmos_03v3` etc.) don't simulate in ngspice-47 ("unknown parameter (e9)"). It's a known ngspice-47 regression (same error in github.com/2AMLogic/gf180-pll/issues/153, fixed there by going back to ngspice-46). So we use a plain **`nfet_03v3` with W = L = 16 µm** (≈ 1.01 pF above ~1 V) with drain, source and bulk on vss. No current can flow (Vds = 0), so it's just the gate capacitance. In layout it stays an nfet, so LVS is happy.

## 5. Stage 2/3: the 500 Ω pad path, and why 10 kΩ units

On Tiny Tapeout every analog pin goes through switches and routing, roughly < 500 Ω and < 5 pF (TT lists this under sky130, not confirmed for GF, so we treat it as a guide). The reference current flows through those 500 Ω, so the reference that reaches the ladder is lower/higher than what I apply: drop = I × 500 Ω.

- 1 kΩ units → 113 µA → 56 mV drop at each end (half a step!).
- 10 kΩ units → 11 µA → 5.6 mV.

We simulated all four combinations:

![ladder comparison](figures/fig_ladder.png)

| Case | Ladder current | Wrong | Worst tap error before next edge |
|---|---|---|---|
| 1 kΩ, ideal refs | 113 µA | 1/38 | 0.01 mV |
| 1 kΩ + 500 Ω pads | 100 µA | 8/38 | 37.6 mV |
| 10 kΩ, ideal refs | 11 µA | 0/38 | 3.2 mV |
| **10 kΩ + 500 Ω pads** | **11 µA** | **0/38** | **5.4 mV** |

So: **10 kΩ units (L = 19.6 µm), ~80 kΩ ladder, ~10 µW.** The leftover 5.4 mV is 0.05 LSB and systematic (all thresholds pulled a bit towards the middle), so calibration takes it out.

The tradeoff I had to get my head around: higher R means less pad error, but the tap refills slower after each kick (τ = R × C), and every cycle's kick acts like a small average current through the ladder, which gives a small steady offset that grows with R. Claude's first estimate said the tap would recover to 0.07 mV, the simulation said 1–3 mV, because the comparator kicks the tap again at the falling edge (reset) and the average-current effect. Still fine, but it's why we didn't go higher than 10 kΩ.

About the clock: on TT the clock comes from the demo board's microcontroller and I can change it whenever I want. `clock_hz` in `info.yaml` is just the nominal value. So we design and check at 100 ns, and slower is only better.

## 6. What "good" means for an ADC: INL and DNL

- **LSB** = one step = 112.5 mV.
- **DNL** = (actual width of a code − 1 LSB) / 1 LSB. Is each code band the right width?
- **INL** = (actual threshold − ideal threshold) / 1 LSB. Is each threshold in the right place?
- The usual target is |INL| and |DNL| < 0.5 LSB: every code exists, codes never go backwards, and no input is reported more than one code off.

Example from stage 1 (before the tap caps): code 1 was 200 ns wide instead of 409 → DNL = −0.51 LSB, so it failed. That's what the uneven code bands were.

Other ADC tests exist (SNR/SINAD/ENOB with a sine and FFT, SFDR, missing codes, metastability), but for a tape-out the important one for a flash is: **random mismatch moves each comparator's threshold**, which is INL/DNL. Hence Monte Carlo.

## 7. Monte Carlo: comparator offset from mismatch

**What it is:** simulate the same circuit many times, each time with every transistor randomly nudged by amounts the foundry measured on real silicon. Each run = one virtual chip. We don't invent the numbers and we don't change W/L: with `.param sw_stat_mismatch=1`, every `nfet_03v3`/`pfet_03v3` in the PDK model draws its own random
- ΔVth (`delvto`), σ = 0.7071 · A_VT / √(W·L), A_VT = 7.15 mV·µm (NMOS), 6.66 mV·µm (PMOS),
- β error (`mulu0`), from A_β = 0.70 %·µm (NMOS), 0.28 %·µm (PMOS).

(Pelgrom: mismatch ∝ 1/√area, so halving σ needs 4× the area.)

**How we ran it** (`xschem/tb_comparator_mc.sch`, `sim/tools/mc_offset.py`): one slice (comparator + buffers + latch), `inn` fixed at 1.55 V, `inp` ramped 1.49 → 1.61 V at 1 mV per clock. The first clock where the latch says "inp > inn" gives that chip's offset (±0.5 mV). 20 copies of the slice per netlist × 10 seeds = **200 chips**. Target: 3σ ≤ 0.25 LSB = 28 mV (leaves half of the 0.5 LSB budget for everything else).

![Monte Carlo offset](figures/fig_mc_offset.png)

**Result: σ = 7.2 mV, 3σ = 21.7 mV (0.19 LSB), worst of 200 = −23.5 mV. PASS.** The bars follow the Gaussian nicely (99.5 % within 3σ).

Monte Carlo isn't required by TT or the foundry (they only check DRC/LVS/precheck). It's for me, to be sure the chip I get back works.

**And at the corners?** Plain corner runs (tt/ss/ff) don't include mismatch at all (in a corner run M1 and M2 are perfect twins). So instead of re-running 200 chips per corner, we took the seed that contained the worst chips (seed 105, 20 chips) and re-ran exactly the same chips at other conditions. Same seed → same random draws for every transistor. We checked that first: the worst chip came back at exactly −23.5 mV.

Quick reminder of what the corner letters mean: first letter NMOS, second PMOS; t = typical, s = slow (higher Vth, lower mobility, less current), f = fast. ss and ff are about ±3σ of the global process spread, every real chip lies in between. Combined with temperature (hot = slower) and supply.

![MC at corners](figures/fig_mc_corners.png)

The lines are almost flat: each chip keeps its own offset whatever the corner or temperature, because it's frozen into the input pair's ΔVth. The only visible effect is the tap: at the top tap (t6, 1.89 V) the input pair has more overdrive, so the β part of the offset counts more (offset ≈ ΔVth + (Vov/2)·Δβ/β). Worst: ss/85 °C/t6, estimated 3σ ≈ 23 mV. Still under 28 mV. **Comparator sizing is final.**

## 8. Making the testbench realistic (step 2)

Three things were still ideal: the clock, the outputs and VIN.

**Clock buffer.** The TT clock pin is at the top right of the tile, and it has to drive the clk gates of all 7 comparators (tail transistor + 4 reset PMOS each). How we sized it:
1. load: ≈ 12 fF per comparator → 85 fF, plus up to ~100 fF of wire for the worst-case 670 µm route ≈ 185 fF;
2. the wire itself is ~120 Ω, so its RC delay is ~6 ps; distance only matters as capacitance;
3. fan-out-of-4 rule: 185 fF / 2.5 fF ≈ 74 → ~3 stages, we want it non-inverting and timing is relaxed at 100 ns → **2 inverters: unit → 6×** (`clkbuf` = `inv` + `inv6`, Wp 12 µm/Wn 6 µm);
4. **one shared buffer for all 7**, not one per comparator, so they all sample at the same instant (no skew).

Result: 0.18 ns edges at the comparators even with a slow 1 ns input edge, 0.31 ns delay.

**Output drivers.** One `buffer` per output (`th0–6 → d0–6`, `ye0–2 → y0–2`), so the TT output mux + wire (~100 fF) doesn't load the latches and encoder.

**VIN path.** Generator 50 Ω → pad 5 pF → 500 Ω → chip `vin`. And here it broke again: **24 of 38 wrong**, every one exactly one code too low. VIN on the chip dived at every decision, for a moment down to ~1.43 V (≈ 150 mV), right below the tap. This is the same kickback as on the taps, but now all 7 comparators kick VIN at once, and behind the 500 Ω there was nothing to hold it (the 5 pF pad cap is on the wrong side of the 500 Ω).

![VIN kickback](figures/fig_vin_kickback.png)

Fix: same idea as the taps, a charge reservoir on `vin` on the chip. We tried 1, 3 and 7 pF:

| VIN cap | VIN dip | Wrong | errors only when VIN is within |
|---|---|---|---|
| none | up to ~150 mV | 24/38 | up to 55 mV of a threshold |
| 1 pF | — | 3/38 | 7.3 mV |
| 3 pF | 21 mV | 3/38 | 7.0 mV |
| **7 pF** | **10 mV** | **2/38** | **3.9 mV** |

We chose **7 pF** (`M_CVIN` = nfet 16×16 µm, m = 7 in `flash_core`). Each tap has 1 pF for its one comparator, VIN feeds 7 comparators, so 7 pF gives it the same capacitance per comparator. Then VIN and the tap dip by the same amount at the same moment and the comparator, which only looks at the difference, doesn't care. Cost ≈ 1800 µm² (1.6 % of the tile).

The 2 "wrong" left are not kickback: VIN was 1.4–3.9 mV from the *ideal* threshold, but the real taps are ~5 mV off because of the pad drops (section 5). `flash_meas.py` now also prints "real errors" (VIN > 10 mV from a threshold, or binary code ≠ thermometer). Those are 0.

## 9. Corners of the whole ADC

`sim/tools/flash_corners.py`: the full testbench (clock buffer, drivers, VIN cap, pads, pin loads) at 5 conditions. MOS corner, resistor corner, temperature and VDD (the clock amplitude follows VDD).

| Condition | MOS / resistor corner | Real errors | clk edge at comparators | Buffer delay | Power |
|---|---|---|---|---|---|
| tt, 27 °C, 3.3 V | typical / typical | **0** | 181 ps | 311 ps | 80.7 µW |
| ss, 85 °C, 3.0 V | ss / res_ss | **0** | 374 ps | 385 ps | 65.1 µW |
| ff, 0 °C, 3.6 V | ff / res_ff | **0** | 140 ps | 287 ps | 103.7 µW |
| ss, 0 °C, 3.0 V | ss / res_ff | **0** | 313 ps | 341 ps | 65.8 µW |
| ff, 85 °C, 3.6 V | ff / res_ss | **0** | 165 ps | 316 ps | 104.5 µW |

Every corner has the same 2 near-threshold "wrong" conversions as typical (VIN < 4 mV from the ideal threshold, explained in section 8) and 0 real errors. Even the slowest corner (ss, hot, 3.0 V) gives clean 0.37 ns clock edges. The resistor corner changes the ladder current (9.7–13.4 µA) but because the ladder is ratiometric the thresholds don't move.

In the plot each dot is one conversion. All 5 corners sit on the ideal staircase.

![ADC corners](figures/fig_adc_corners.png)

## 10. Tiny Tapeout top level

`xschem/tt_um_tomprus00_flash_adc_3b.sch` (top module `tt_um_tomprus00_flash_adc_3b`, author Ioannis Tompris, discord tomprus00):

| TT pin | Our signal |
|---|---|
| `ua[0]` | VIN |
| `ua[1]` | VREFH |
| `ua[2]` | VREFL |
| `clk` | sampling clock |
| `uo_out[2:0]` | Y2..Y0 (binary code) |
| `uio_out[6:0]` | D6..D0 (thermometer, for debugging), `uio_oe[6:0]` = 1 |
| `uo_out[7:3]`, `uio_out[7]`, `uio_oe[7]` | tied low |
| `ui_in`, `uio_in`, `ena`, `rst_n`, `ua[7:3]` | not used |

Unused outputs are tied through the PDK tie cells (`gf180mcu_fd_sc_mcu7t5v0__tiel` / `__tieh`), one per pin, so no two TT pins share a net (LVS doesn't like that). They have ready-made magic layouts.

Testbench `xschem/tb_tt_um_tomprus00_flash_adc_3b.sch` drives the real TT pin names (`ua[0..2]`, `clk`, `VDPWR`) with the same pad paths and loads. Result: same 0 real errors and the same power as the core testbench, the tied outputs sit at 0 V, `uio_oe[6:0]` at 3.3 V and `uio_oe[7]` at 0 V. So the wiring and the tie cells are right. (Small gotcha: ngspice's `wrdata` can't handle node names like `ua[0]`, it reads the brackets as an index, so the check reads the `.raw` file instead.)

The TT files are in `tt/`: `info.yaml` (title, 10 MHz, 3 analog pins, pinout), `src/project.v` (blackbox stub), `docs/info.md`.

Tile (from TT's `tt_analog_1x2.def`): **346.64 × 325.36 µm**. `clk` and the digital outputs are on the top edge, `ua[0..2]` on the bottom edge at the right. So in the floorplan the ladder, the VIN cap and the comparators go bottom right, the clock buffer, encoder and output drivers towards the top.

## 11. Numbers so far

| | Value | Notes |
|---|---|---|
| Resolution | 3 bits, LSB 112.5 mV | VREFL 1.1 V, VREFH 2.0 V |
| Sampling rate | 10 MS/s (designed), any slower clock works | |
| Power (typical) | ≈ 81 µW | 71 µW VDD (comparators, logic, buffers) + 10 µW ladder |
| Power (corners) | 65 µW (ss, 85 °C, 3.0 V) … 104 µW (ff, 0 °C, 3.6 V) | |
| Comparator offset | σ 7.2 mV, 3σ ≤ 23 mV at every corner | 0.2 LSB |
| Ladder/pad error | ≤ 5.4 mV | systematic, calibratable |
| Capacitors | 7 × 1 pF (taps) + 7 pF (VIN) | ≈ 3600 µm² of gate area |
| Area | to be measured in layout | rough guess: caps ~4–5k µm² with spacing, rest small, so roughly 10 % of the tile |

## 12. Open items and next steps

**Before/with layout (tomorrow):**
1. ~~Top module name~~ done: `tt_um_tomprus00_flash_adc_3b` (author and discord filled in `info.yaml`). The layout top cell must have exactly this name.
2. **Layout** in magic: comparator slice with a matched input pair (interdigitated / common centroid, dummies, symmetric wiring), array it ×7, ladder (matched, dummies at the ends), the MOS caps, clock buffer, encoder, drivers, tie cells. Then the top in the 1×2 analog template: Metal4 power stripes, pins, no Metal5.
3. DRC, LVS (`tt_um_tomprus00_flash_adc_3b` netlist from xschem), PEX and a post-layout run of the testbench (and Monte Carlo on the extracted netlist if there's time).
4. TT precheck / GitHub Actions.

**Characterisation (can wait until after layout, better on the extracted netlist):** proper INL/DNL measurement, maximum clock, whole-ADC Monte Carlo, sine + FFT (ENOB), metastability, supply bounce / decoupling.

**Deadline:** the handoff file lists TTGF26c closing on **2026-12-07** (read on 2026-11-30). If that's still true, layout tomorrow means the next shuttle. Check tinytapeout.com/runs.

## 13. Where everything is

| What | Where |
|---|---|
| ADC schematic | `xschem/flash_core.sch` (+ cells `comparator`, `buffer`, `inv`, `inv6`, `clkbuf`, `nand2`, `sr_latch`, `encoder`) |
| TT top level | `xschem/tt_um_tomprus00_flash_adc_3b.sch`, tie cells `xschem/tieh.sym`, `tiel.sym` |
| Testbenches | `xschem/tb_flash.sch` (core), `xschem/tb_tt_um_tomprus00_flash_adc_3b.sch` (top), `xschem/tb_comparator_mc.sch` (Monte Carlo) |
| Scripts | `sim/tools/flash_meas.py` (check codes + kickback), `mc_offset.py`, `mc_corner.py`, `plot_corner.py`, `flash_corners.py`, `doc_figures.py` |
| Data | `sim/data/` (`mc/`, `corners/`, `st_*.txt`, `cvin_*.txt`) |
| TT files | `tt/info.yaml`, `tt/src/project.v`, `tt/docs/info.md` |
| GitHub repo (new, for the submission) | https://github.com/Tomprus00/ttgf-flash-adc-3b, local clone `/foss/designs/ttgf-flash-adc-3b` (only the TT template so far) |
| Constraints | `TT_GF180_CONSTRAINTS.md` |
| Backups of edited schematics | `sim/scratch/*.before_*.sch` |

## 14. Starting layout: the inverter by hand (7 Dec)

So the magic instructions were going way over my head, so I asked for a proper step-by-step guide. It's in `docs/layout_guide_01_inverter.pdf` (source `.tex` next to it, figures in `docs/figures/layout/`).

The idea is to draw the inverter by hand, one layer at a time from the bottom up: n-well → diffusions → taps → poly → contacts → metal1 → pins. Every step has the exact `box ... / paint ...` commands, a screenshot from magic, and why the numbers are what they are (which DRC rule).

![layer stack](figures/layout/fig_stack.png)

Things worth remembering:
- A transistor is just poly crossing diffusion. L = poly width (0.28 µm), W = how much diffusion the poly crosses.
- PMOS needs an n-well. The well needs an n-tap to vdd and the substrate needs a p-tap to vss, otherwise the bodies float.
- Metal5 is banned on TT GF180, so Metal4 is the top. The inverter only needs metal1.
- The reference inverter got 2 DRC errors on the first try: metal1 has to stick out 0.055 µm past a contact (CO.6), and the tiny input pad was below the minimum metal1 area of 0.1444 µm² (M1.3). After fixing those: **DRC 0, LVS OK** against `inv.sch`.
- The reference copy is in `mag_ref/` (`inv_steps.tcl` draws the whole thing in one go). It's only there to compare against; my own one goes in `mag/inv.mag`.

## 15. Inverter done, buffer = first hierarchy (7 Dec)

My hand-drawn inverter passed: DRC 0, LVS OK. Next was the buffer, which is just two of my inverters placed as subcells in a new cell `buffer`, plus a metal1 strap (out → in) and rails. Guide: `docs/layout_guide_02_buffer.pdf`.

![buffer](figures/layout/fig_buf5.png)

What went wrong on the way (good lessons):
- Putting the inverters 2.3 µm apart so the taps touch gave 2 DRC errors: the tap contacts of the two cells end up 0.13 µm apart, and contacts need 0.24 µm (CO.2a). Each cell was clean by itself, the *combination* wasn't. Fix: 2.6 µm pitch, and bridge the rails with metal1 in the parent.
- LVS with `-s ../xschem/buffer.sch` fails ("inv IS MISSING"), because sak-lvs netlists with the PDK xschemrc and can't see our own symbols. Fix: `mag/make_lvs_netlists.sh` writes `mag/netlist/<cell>.spice` with the project xschemrc, and LVS uses `-s netlist/buffer.spice`.
- Labels in the parent must sit on paint of the parent, so I paint a copy of the metal under `in`/`out`.

## 16. nand2 + buffer done for me, inv6 = fingers (7 Dec)

I asked Claude to do `buffer` and `nand2` so I can jump to fingers. Both are in `mag/` now, DRC 0 and LVS OK. `nand2` has the two NMOS in series on one diffusion strip, with no contact in the middle (the shared node between them doesn't need one), and the two PMOS in parallel sharing the middle drain. It's taller than the inverter (W = 2 µm for all four devices).

Guide 3 (`docs/layout_guide_03_inv6_fingers.pdf`) is `inv6` by hand: PMOS 12 µm = 4 fingers of 3 µm, NMOS 6 µm = 2 fingers of 3 µm.

![fingers](figures/layout/fig_fingers_concept.png)

So basically a finger is just a slice of the transistor. The slices sit on one diffusion strip and share source/drain (S D S D S), and the gates are joined by a poly bar. Extraction finds 6 separate W = 3 µm transistors and LVS adds the parallel ones back up to nf = 4 / nf = 2. The shared drain columns get half the area (0.78 p vs 1.32 p for an end column), which means less drain capacitance.

Generator lesson: the PDK fet generator with nf > 1 gives DRC errors on its own (tiny separate gate contacts). Fix: `botc 0 diffcov 70` plus one metal1 bar across the gate contacts → DRC 0.

## 17. All digital cells done + comparator drawn (7 Dec)

Asked Claude to do inv6, clkbuf, sr_latch and encoder so we can get to the comparator. All in `mag/`, all **DRC 0 and LVS "circuits match uniquely"**:

| cell | how | transistors | size |
|---|---|---|---|
| inv6 | the guide-3 reference (4 + 2 fingers) | 6 | 5.0 × 10.1 µm |
| clkbuf | inv + inv6 in a row, routed | 8 | 7.7 × 11.7 µm |
| sr_latch | 2 nand2 + buffer, routed | 12 | 12.3 × 10.6 µm |
| encoder | 6 inv + 8 nand2 + buffer, routed | 48 | 49.5 × 13.0 µm |

The routed ones come from `mag/tools/rowroute.py`: it puts the cells in a row with their n-wells touching, joins the vdd/vss rails at every boundary (the cells have different heights, so there's a little metal1 jog), and wires every net as via1 → metal2 straight up → via2 → a metal3 track above the row. Specs are in `mag/tools/specs/`. `mag/tools/check.sh <cell>` runs DRC + LVS.

The comparator is drawn by `mag/tools/comparator_gen.py` and passed LVS on the first try (17 transistors). The matching choices are written up for me to review in `docs/layout_review_comparator.pdf`. Main one: the input pair is a **cross-quad** (M1 top-left + bottom-right, M2 top-right + bottom-left), so gradients cancel in x and y and `dip`/`dim` get exactly the same drain area. The 1D ABBA version would have given 1.76 vs 1.04 µm².

![comparator](figures/layout/fig_comp_annotated.png)

Area: core 205 µm², M_CAP 275 µm², whole cell 17 × 41.4 µm ≈ 704 µm². The cap is bigger than the comparator!

ABBA vs cross-quad (added to the review PDF): Claude drew the one-row ABBA too, for comparison.

![abba vs cross-quad](figures/layout/fig_abba_cq_sketch.png)

Both cancel a linear gradient, so that's not the difference (Claude's first version of the PDF overclaimed this, fixed now). The real wins of the cross-quad: equal edge stress (in ABBA both M1 fingers sit at the diffusion ends and M2 at none) and equal drain area (ABBA: dip 1.76 vs dim 1.04 µm²). Dummies would fix ABBA's edge problem but not the drain area.

My review decisions: keep the cross-quad, no dummies, latch crossover asymmetry OK, tail/reset/clock OK. Guard ring around the pair: decide when placing the slices in flash_core.
(Reminder to self on M_CAP: the 1 pF on `inn` is the kickback reservoir. Without it the ladder tap (only ~15 fF) dips 190–330 mV when the tail switches on, right during the decision.)

## 18. flash_core in layout

Claude built the rest of the core: slice (comparator + 2 buffers + SR latch), the ladder, the VIN cap and the whole flash_core. Magic DRC 0, LVS matches uniquely (325 devices, 164 nets). Full briefing in `docs/layout_brief_flash_core.pdf`.

![flash_core](figures/layout/fig_core_annotated.png)

Things I want to remember:
- Floorplan goes bottom to top because TT puts the analog pins at the bottom and the digital pins at the top: CVIN, ladder, buses, slices, channel, encoder/drivers.
- The ladder is a snake with one resistor on each slice boundary, so every tap sits right under its comparator. Spreading it over 160 µm costs at most 0.011 LSB for a 1 % gradient, fine for 3 bits.
- Claude's own LVS catch: a metal2 clock wire crossed the outp riser and shorted it. DRC was clean (touching metal is legal), only LVS saw it. Crossing wires go on different layers.
- 170.8 × 125.8 µm, about 19 % of the 1x2 tile.
- Open: move clk off the tap cap (~0.6 mV systematic kick), guard ring (Claude says no).


## 19. Fixed references, finger caps, and the whole chip (7 Dec, evening)

I didn't want to spend 3 analog pins, so VREFH/VREFL are now made on chip: 30 equal 10 kΩ units from VDD to GND, 10 below the ladder, the 8 ladder units, 12 above. Thresholds are VDD·(10+k)/30, so 1.21 … 1.87 V at 3.3 V and one LSB = VDD/30 = 110 mV. It's ratiometric: if VDD moves, the thresholds move with it. Why many small resistors and not one long one: the ratio depends on matching, and equal units next to each other match best. Same total area anyway.

Claude also checked something I hadn't thought about: a 16 µm-long MOS cap isn't a perfect capacitor, because its channel has resistance (τ ≈ 0.9 ns, longer than the 0.3 ns kick!). BSIM doesn't model that, so the old sims were a bit optimistic. Fix: 4 fingers of L 4 µm (τ goes with L², so 16× faster). Segmented model sims: still 0 errors.

Corners with both changes (full ADC, 38 conversions each):

| corner | refs | real errors | max kick | power |
|---|---|---|---|---|
| tt 27 °C 3.3 V | 1.10 / 1.98 V | 0 | 7.8 mV | 107 µW |
| ss 85 °C 3.0 V | 1.00 / 1.80 V | 0 | 6.8 mV | 81 µW |
| ff 0 °C 3.6 V | 1.20 / 2.16 V | 0 | 8.8 mV | 144 µW |
| ss 0 °C 3.0 V | 1.00 / 1.80 V | 0 | 6.2 mV | 89 µW |
| ff 85 °C 3.6 V | 1.20 / 2.16 V | 0 | 9.4 mV | 134 µW |

(Each non-tt corner flags one sample, but VIN there is only 1.3 mV from a threshold, so that's a coin flip, not an error.)

Then the real foundry DRC (KLayout, the one TT runs) found 3 things magic didn't: n+ taps of neighbouring cells too close (NP.2), divider resistors too close (HRES.1), and the n-well at the ends of the slice row. All fixed. Lesson: magic DRC clean ≠ foundry clean, always run the KLayout deck too.

And finally the whole chip in the TT tile:

![top](figures/layout/fig_top_full.png)

flash_core at the bottom right (VIN pin ua[0] is at the bottom right), the two Metal4 power stripes sit right on the core's vdd/vss straps, outputs go up in metal4 and across in metal3 to the pins at the top, and the 14 unused outputs get tie cells (each with a filltie next to it for the well taps). Magic DRC 0, LVS matches uniquely (353 devices), KLayout DRC + antenna 0, and the actual TT precheck run locally: all 12 checks pass 🎉

## 20. Post-layout simulation (PEX) and push (7 Dec, night)

Claude extracted the whole chip with magic (all 462 devices + 1096 parasitic caps, coupling between wires included, every wire up to the pins) and ran it in the same full-ADC testbench at all 5 corners. (First try was super slow: 5 ngspice runs × 8 threads on 20 cores = threads waiting on each other. With 4 threads each, all 5 corners take 3 minutes.)

| corner | wrong / real (10 mV rule) | systematic offset | power |
|---|---|---|---|
| tt 27 °C 3.3 V | 5 / 0 | +6.4 … +6.8 mV | 135 µW |
| ss 85 °C 3.0 V | 2 / 0 | +0.9 … +8.3 mV | 104 µW |
| ff 0 °C 3.6 V | 4 / 1 | +10.1 … +13.3 mV | 178 µW |
| ss 0 °C 3.0 V | 2 / 0 | +1.4 … +8.1 mV | 111 µW |
| ff 85 °C 3.6 V | 4 / 1 | +9.6 … +13.1 mV | 169 µW |

What it means: after layout, all 7 comparators have the same small offset (+7 mV typical, up to +13 mV at ff), so all thresholds move up together by about 0.1 LSB. The "wrong" codes are all VIN just above a threshold reading one code low. No missing codes, no added DNL/INL, and even with the random mismatch (3σ 23 mV) it stays under ½ LSB. Likely cause: the VIN-side internal node of the StrongARM has ~4.5 % more capacitance than the tap-side one (2.77 vs 2.65 fF) plus 0.23 fF from the clock wire. Latch outputs and junction areas are perfectly balanced. I decided not to fix it (deadline, and 0.1 LSB doesn't matter at 3 bits). On the real chip I'd just measure the offset once.

Then pushed everything (deliverables + sources) to github.com/Tomprus00/ttgf-flash-adc-3b.
