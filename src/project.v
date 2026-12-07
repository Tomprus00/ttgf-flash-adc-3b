/*
 * 3-bit flash ADC (GF180, Tiny Tapeout analog) - blackbox stub.
 * The real circuit is the custom layout (xschem: flash_adc/xschem/tt_um_tomprus00_flash_adc_3b.sch).
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_tomprus00_flash_adc_3b (
    input  wire       VGND,
    input  wire       VDPWR,    // 3.3 V
    input  wire [7:0] ui_in,    // unused
    output wire [7:0] uo_out,   // [2:0] = Y2..Y0 binary code, [7:3] tied low
    input  wire [7:0] uio_in,   // unused
    output wire [7:0] uio_out,  // [6:0] = D6..D0 thermometer (debug), [7] tied low
    output wire [7:0] uio_oe,   // [6:0] = 1 (outputs), [7] = 0
    inout  wire [7:0] ua,       // ua[0] = VIN (references are on chip, ratiometric to VDPWR)
    input  wire       ena,
    input  wire       clk,      // sampling clock (one conversion per rising edge)
    input  wire       rst_n     // unused
);

endmodule
