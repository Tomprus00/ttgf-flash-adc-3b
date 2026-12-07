v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {tb_tt_um_tomprus00_flash_adc_3b: same stimulus as tb_flash, but through the real TT pin names (checks top-level wiring + tie cells)} -900 -400 0 0 0.35 0.35 {}
C {tt_um_tomprus00_flash_adc_3b.sym} 0 0 0 0 {name=xtop}
C {lab_pin.sym} 150 -50 0 1 {name=l1 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 150 -30 0 1 {name=l2 sig_type=std_logic lab=0}
C {lab_pin.sym} -150 -50 0 0 {name=l3 sig_type=std_logic lab=ui_in[7:0]}
C {lab_pin.sym} 150 -10 0 1 {name=l4 sig_type=std_logic lab=uo_out[7:0]}
C {lab_pin.sym} -150 -30 0 0 {name=l5 sig_type=std_logic lab=uio_in[7:0]}
C {lab_pin.sym} 150 10 0 1 {name=l6 sig_type=std_logic lab=uio_out[7:0]}
C {lab_pin.sym} 150 30 0 1 {name=l7 sig_type=std_logic lab=uio_oe[7:0]}
C {lab_pin.sym} 150 50 0 1 {name=l8 sig_type=std_logic lab=ua[7:0]}
C {lab_pin.sym} -150 -10 0 0 {name=l9 sig_type=std_logic lab=vdd}
C {lab_pin.sym} -150 10 0 0 {name=l10 sig_type=std_logic lab=clk}
C {lab_pin.sym} -150 30 0 0 {name=l11 sig_type=std_logic lab=vdd}
C {vsource.sym} -900 350 0 0 {name=VDD value=3.3 savecurrent=false}
C {lab_pin.sym} -900 320 0 0 {name=l12 sig_type=std_logic lab=vdd}
C {gnd.sym} -900 380 0 0 {name=g0 lab=0}
C {vsource.sym} -770 350 0 0 {name=VCK value="pulse(0 3.3 0 1n 1n 49n 100n)" savecurrent=false}
C {lab_pin.sym} -770 320 0 0 {name=l13 sig_type=std_logic lab=clk}
C {gnd.sym} -770 380 0 0 {name=g1 lab=0}
C {vsource.sym} -640 350 0 0 {name=VIN value="pwl(0 1.0 4u 2.1)" savecurrent=false}
C {lab_pin.sym} -640 320 0 0 {name=l14 sig_type=std_logic lab=vin_gen}
C {gnd.sym} -640 380 0 0 {name=g2 lab=0}
C {vsource.sym} -510 350 0 0 {name=VREFH value=2.0 savecurrent=false}
C {lab_pin.sym} -510 320 0 0 {name=l15 sig_type=std_logic lab=vrefh_src}
C {gnd.sym} -510 380 0 0 {name=g3 lab=0}
C {vsource.sym} -380 350 0 0 {name=VREFL value=1.1 savecurrent=false}
C {lab_pin.sym} -380 320 0 0 {name=l16 sig_type=std_logic lab=vrefl_src}
C {gnd.sym} -380 380 0 0 {name=g4 lab=0}
C {res.sym} -900 150 0 0 {name=RGEN value=50 footprint=1206 device=resistor m=1}
C {lab_pin.sym} -900 120 0 0 {name=l17 sig_type=std_logic lab=vin_src}
C {lab_pin.sym} -900 180 0 0 {name=l18 sig_type=std_logic lab=vin_gen}
C {capa.sym} -800 150 0 0 {name=CPAD value=5p m=1 footprint=1206 device="ceramic capacitor"}
C {lab_pin.sym} -800 120 0 0 {name=l19 sig_type=std_logic lab=vin_src}
C {lab_pin.sym} -800 180 0 0 {name=l20 sig_type=std_logic lab=0}
C {res.sym} -700 150 0 0 {name=RPV value=500 footprint=1206 device=resistor m=1}
C {lab_pin.sym} -700 120 0 0 {name=l21 sig_type=std_logic lab=ua[0]}
C {lab_pin.sym} -700 180 0 0 {name=l22 sig_type=std_logic lab=vin_src}
C {res.sym} -600 150 0 0 {name=RPH value=500 footprint=1206 device=resistor m=1}
C {lab_pin.sym} -600 120 0 0 {name=l23 sig_type=std_logic lab=ua[1]}
C {lab_pin.sym} -600 180 0 0 {name=l24 sig_type=std_logic lab=vrefh_src}
C {res.sym} -500 150 0 0 {name=RPL value=500 footprint=1206 device=resistor m=1}
C {lab_pin.sym} -500 120 0 0 {name=l25 sig_type=std_logic lab=ua[2]}
C {lab_pin.sym} -500 180 0 0 {name=l26 sig_type=std_logic lab=vrefl_src}
C {code.sym} -900 480 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
.lib $::180MCU_MODELS/sm141064.ngspice res_typical
.include /foss/pdks/gf180mcuD/libs.ref/gf180mcu_fd_sc_mcu7t5v0/spice/gf180mcu_fd_sc_mcu7t5v0.spice
"}
C {code.sym} -680 480 0 0 {name=NGSPICE only_toplevel=true
value="
CWCLK clk 0 100f
CLY0 uo_out[0] 0 100f
CLY1 uo_out[1] 0 100f
CLY2 uo_out[2] 0 100f
CLD0 uio_out[0] 0 100f
CLD1 uio_out[1] 0 100f
CLD2 uio_out[2] 0 100f
CLD3 uio_out[3] 0 100f
CLD4 uio_out[4] 0 100f
CLD5 uio_out[5] 0 100f
CLD6 uio_out[6] 0 100f
.control
set wr_singlescale
set wr_vecnames
save v(clk) v(ua[0]) v(ua[1]) v(ua[2]) v(uo_out[0]) v(uo_out[1]) v(uo_out[2]) v(uo_out[3]) v(uo_out[7]) v(uio_out[0]) v(uio_out[1]) v(uio_out[2]) v(uio_out[3]) v(uio_out[4]) v(uio_out[5]) v(uio_out[6]) v(uio_out[7]) v(uio_oe[0]) v(uio_oe[6]) v(uio_oe[7]) v(xtop.x1.t0) v(xtop.x1.t1) v(xtop.x1.t2) v(xtop.x1.t3) v(xtop.x1.t4) v(xtop.x1.t5) v(xtop.x1.t6) i(vdd) i(vrefh)
tran 20p 4u
meas tran i_vdd avg i(vdd) from=0.5u to=4u
meas tran i_ref avg i(vrefh) from=0.5u to=4u
meas tran uo3 avg v(uo_out[3]) from=0.5u to=4u
meas tran uo7 avg v(uo_out[7]) from=0.5u to=4u
meas tran uio7 avg v(uio_out[7]) from=0.5u to=4u
meas tran oe0 avg v(uio_oe[0]) from=0.5u to=4u
meas tran oe6 avg v(uio_oe[6]) from=0.5u to=4u
meas tran oe7 avg v(uio_oe[7]) from=0.5u to=4u
wrdata data/tb_tt_um_tran.txt v(clk) v(ua[0]) v(uo_out[0]) v(uo_out[1]) v(uo_out[2]) v(uio_out[0]) v(uio_out[1]) v(uio_out[2]) v(uio_out[3]) v(uio_out[4]) v(uio_out[5]) v(uio_out[6]) v(xtop.x1.t0) v(xtop.x1.t1) v(xtop.x1.t2) v(xtop.x1.t3) v(xtop.x1.t4) v(xtop.x1.t5) v(xtop.x1.t6)
write tb_tt_um_tomprus00_flash_adc_3b.raw
.endc
"}
