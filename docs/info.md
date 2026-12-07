## How it works

A 3-bit flash ADC. The references are made on chip: a string of 30 equal 10 kΩ poly resistors from VDD to GND (10 below the ladder, the 8-resistor ladder, 12 above it) puts the bottom of the ladder at VDD·10/30 and the top at VDD·18/30. The 7 thresholds are VDD·(10+k)/30, k = 1…7: 1.21 V … 1.87 V at VDD = 3.3 V, one LSB = VDD/30 = 110 mV. The thresholds scale with VDD (ratiometric).

Seven clocked StrongARM comparators compare VIN (`ua[0]`) with the thresholds on every rising edge of `clk`. SR latches hold the decisions (thermometer code D0–D6), and a NAND encoder turns them into the binary code Y2..Y0.

Each tap has a 1 pF MOS capacitor and VIN has 7 pF on chip, to absorb the comparator kickback. A small clock buffer drives all 7 comparators.

Nominal: VDD 3.3 V, clock 10 MHz (any slower clock works). The reference string draws about 11 µA.

## How to test

1. Run `clk` at up to 10 MHz.
2. Sweep VIN on `ua[0]` from 1.0 V to 2.1 V. `uo_out[2:0]` counts 0 → 7. The thermometer code is on `uio_out[6:0]`.
3. The code changes from k−1 to k at VIN = VDD·(10+k)/30. Measure VDD on the board and use it to compute the expected thresholds.

## External hardware

A voltage source or DAC for VIN (1.0–2.1 V).
