v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {tb_sr_latch: s and r idle HIGH (like the StrongARM in reset), 10 ns LOW pulses:
s low at 20 n -> q=1, r low at 70 n -> q=0, s low at 120 n -> q=1, r low at 170 n -> q=0; q must HOLD between pulses} -600 -260 0 0 0.3 0.3 {}
C {sr_latch.sym} 0 0 0 0 {name=x1}
C {code.sym} -600 320 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
"}
C {code.sym} -380 320 0 0 {name=NGSPICE only_toplevel=true
value="
.control
set wr_singlescale
set wr_vecnames
tran 10p 200n
wrdata data/tb_sr_latch_tran.txt v(s) v(r) v(q) v(qb) v(x1.qint)
.endc
"}
N -150 -30 -200 -30 {lab=s}
N -150 -10 -200 -10 {lab=r}
N 150 -30 200 -30 {lab=q}
N 150 -10 200 -10 {lab=qb}
N 150 10 200 10 {lab=vdd}
N 150 30 240 30 {lab=0}
N 240 30 240 60 {lab=0}
N -600 170 -600 140 {lab=vdd}
N -480 170 -480 140 {lab=s}
N -360 170 -360 140 {lab=r}
N 350 170 350 140 {lab=q}
N 470 170 470 140 {lab=qb}
C {lab_pin.sym} -200 -30 0 0 {name=l1 sig_type=std_logic lab=s}
C {lab_pin.sym} -200 -10 0 0 {name=l2 sig_type=std_logic lab=r}
C {lab_pin.sym} 200 -30 0 1 {name=l3 sig_type=std_logic lab=q}
C {lab_pin.sym} 200 -10 0 1 {name=l4 sig_type=std_logic lab=qb}
C {lab_pin.sym} 200 10 0 1 {name=l5 sig_type=std_logic lab=vdd}
C {gnd.sym} 240 60 0 0 {name=g6 lab=0}
C {vsource.sym} -600 200 0 0 {name=VDD value=3.3 savecurrent=false}
C {lab_pin.sym} -600 140 0 0 {name=l7 sig_type=std_logic lab=vdd}
C {gnd.sym} -600 230 0 0 {name=g8 lab=0}
C {vsource.sym} -480 200 0 0 {name=VS value="pwl(0 3.3 20n 3.3 20.1n 0 30n 0 30.1n 3.3 120n 3.3 120.1n 0 130n 0 130.1n 3.3)" savecurrent=false}
C {lab_pin.sym} -480 140 0 0 {name=l9 sig_type=std_logic lab=s}
C {gnd.sym} -480 230 0 0 {name=g10 lab=0}
C {vsource.sym} -360 200 0 0 {name=VR value="pwl(0 3.3 70n 3.3 70.1n 0 80n 0 80.1n 3.3 170n 3.3 170.1n 0 180n 0 180.1n 3.3)" savecurrent=false}
C {lab_pin.sym} -360 140 0 0 {name=l11 sig_type=std_logic lab=r}
C {gnd.sym} -360 230 0 0 {name=g12 lab=0}
C {capa.sym} 350 200 0 0 {name=C1 m=1 value=10f}
C {lab_pin.sym} 350 140 0 0 {name=l13 sig_type=std_logic lab=q}
C {gnd.sym} 350 230 0 0 {name=g14 lab=0}
C {capa.sym} 470 200 0 0 {name=C2 m=1 value=10f}
C {lab_pin.sym} 470 140 0 0 {name=l15 sig_type=std_logic lab=qb}
C {gnd.sym} 470 230 0 0 {name=g16 lab=0}
