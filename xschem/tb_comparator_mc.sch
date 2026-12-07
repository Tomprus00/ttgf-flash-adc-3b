v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
C {comparator.sym} 0 0 0 0 {name=x1}
C {lab_pin.sym} -150 -30 0 0 {name=l1 sig_type=std_logic lab=inn}
C {lab_pin.sym} -150 -10 0 0 {name=l2 sig_type=std_logic lab=inp}
C {lab_pin.sym} -150 10 0 0 {name=l3 sig_type=std_logic lab=clk}
C {lab_pin.sym} 150 -30 0 1 {name=l4 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 150 -10 0 1 {name=l5 sig_type=std_logic lab=op}
C {lab_pin.sym} 150 10 0 1 {name=l6 sig_type=std_logic lab=on}
C {lab_pin.sym} 150 30 0 1 {name=l7 sig_type=std_logic lab=0}
C {buffer.sym} 450 -80 0 0 {name=xbp}
C {lab_pin.sym} 300 -100 0 0 {name=l8 sig_type=std_logic lab=op}
C {lab_pin.sym} 600 -100 0 1 {name=l9 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 600 -80 0 1 {name=l10 sig_type=std_logic lab=s}
C {lab_pin.sym} 600 -60 0 1 {name=l11 sig_type=std_logic lab=0}
C {buffer.sym} 450 80 0 0 {name=xbn}
C {lab_pin.sym} 300 60 0 0 {name=l12 sig_type=std_logic lab=on}
C {lab_pin.sym} 600 60 0 1 {name=l13 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 600 80 0 1 {name=l14 sig_type=std_logic lab=r}
C {lab_pin.sym} 600 100 0 1 {name=l15 sig_type=std_logic lab=0}
C {sr_latch.sym} 900 0 0 0 {name=xl}
C {lab_pin.sym} 750 -30 0 0 {name=l16 sig_type=std_logic lab=s}
C {lab_pin.sym} 750 -10 0 0 {name=l17 sig_type=std_logic lab=r}
C {lab_pin.sym} 1050 -30 0 1 {name=l18 sig_type=std_logic lab=q}
C {lab_pin.sym} 1050 -10 0 1 {name=l19 sig_type=std_logic lab=qb}
C {lab_pin.sym} 1050 10 0 1 {name=l20 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 1050 30 0 1 {name=l21 sig_type=std_logic lab=0}
C {vsource.sym} -700 350 0 0 {name=VDD value=3.3 savecurrent=false}
N -700 320 -700 290 {lab=vdd}
C {lab_pin.sym} -700 290 0 0 {name=l22 sig_type=std_logic lab=vdd}
C {gnd.sym} -700 380 0 0 {name=g0 lab=0}
C {vsource.sym} -570 350 0 0 {name=VCK value="pulse(0 3.3 0 100p 100p 49.9n 100n)" savecurrent=false}
N -570 320 -570 290 {lab=clk}
C {lab_pin.sym} -570 290 0 0 {name=l23 sig_type=std_logic lab=clk}
C {gnd.sym} -570 380 0 0 {name=g1 lab=0}
C {vsource.sym} -440 350 0 0 {name=VN value=1.55 savecurrent=false}
N -440 320 -440 290 {lab=inn}
C {lab_pin.sym} -440 290 0 0 {name=l24 sig_type=std_logic lab=inn}
C {gnd.sym} -440 380 0 0 {name=g2 lab=0}
C {vsource.sym} -310 350 0 0 {name=VP value="pwl(0 1.49 12u 1.61)" savecurrent=false}
N -310 320 -310 290 {lab=inp}
C {lab_pin.sym} -310 290 0 0 {name=l25 sig_type=std_logic lab=inp}
C {gnd.sym} -310 380 0 0 {name=g3 lab=0}
C {code.sym} -700 480 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
.param sw_stat_mismatch=1
.option seed=1
"}
C {code.sym} -480 480 0 0 {name=NGSPICE only_toplevel=true
value="
.control
save v(clk) v(inp) v(q) v(op) v(on)
tran 20p 12u
meas tran tq_rise when v(q)=1.65 rise=1 from=150n
meas tran tq_fall when v(q)=1.65 fall=1 from=0
set wr_singlescale
set wr_vecnames
wrdata data/tb_comparator_mc.txt v(clk) v(inp) v(q) v(op) v(on)
.endc
"}
