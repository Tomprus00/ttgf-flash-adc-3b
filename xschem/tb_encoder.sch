v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {tb_encoder: thermometer code counts 0 -> 7 -> 0, 50 ns per code (d_k high while code > k); y2 y1 y0 must equal the code} -700 -260 0 0 0.35 0.35 {}
C {encoder.sym} 0 0 0 0 {name=x1}
C {code.sym} -700 370 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
"}
C {code.sym} -480 370 0 0 {name=NGSPICE only_toplevel=true
value="
.control
set wr_singlescale
set wr_vecnames
tran 10p 750n
wrdata data/tb_encoder_tran.txt v(d0) v(d1) v(d2) v(d3) v(d4) v(d5) v(d6) v(y0) v(y1) v(y2)
.endc
"}
N -150 -60 -200 -60 {lab=d0}
N -150 -40 -200 -40 {lab=d1}
N -150 -20 -200 -20 {lab=d2}
N -150 0 -200 0 {lab=d3}
N -150 20 -200 20 {lab=d4}
N -150 40 -200 40 {lab=d5}
N -150 60 -200 60 {lab=d6}
N 150 -60 200 -60 {lab=y0}
N 150 -40 200 -40 {lab=y1}
N 150 -20 200 -20 {lab=y2}
N 150 0 200 0 {lab=vdd}
N 150 20 240 20 {lab=0}
N 240 20 240 50 {lab=0}
N -700 220 -700 190 {lab=vdd}
N -590 220 -590 190 {lab=d0}
N -480 220 -480 190 {lab=d1}
N -370 220 -370 190 {lab=d2}
N -260 220 -260 190 {lab=d3}
N -150 220 -150 190 {lab=d4}
N -40 220 -40 190 {lab=d5}
N 70 220 70 190 {lab=d6}
N 350 220 350 190 {lab=y0}
N 460 220 460 190 {lab=y1}
N 570 220 570 190 {lab=y2}
C {lab_pin.sym} -200 -60 0 0 {name=l1 sig_type=std_logic lab=d0}
C {lab_pin.sym} -200 -40 0 0 {name=l2 sig_type=std_logic lab=d1}
C {lab_pin.sym} -200 -20 0 0 {name=l3 sig_type=std_logic lab=d2}
C {lab_pin.sym} -200 0 0 0 {name=l4 sig_type=std_logic lab=d3}
C {lab_pin.sym} -200 20 0 0 {name=l5 sig_type=std_logic lab=d4}
C {lab_pin.sym} -200 40 0 0 {name=l6 sig_type=std_logic lab=d5}
C {lab_pin.sym} -200 60 0 0 {name=l7 sig_type=std_logic lab=d6}
C {lab_pin.sym} 200 -60 0 1 {name=l8 sig_type=std_logic lab=y0}
C {lab_pin.sym} 200 -40 0 1 {name=l9 sig_type=std_logic lab=y1}
C {lab_pin.sym} 200 -20 0 1 {name=l10 sig_type=std_logic lab=y2}
C {lab_pin.sym} 200 0 0 1 {name=l11 sig_type=std_logic lab=vdd}
C {gnd.sym} 240 50 0 0 {name=g12 lab=0}
C {vsource.sym} -700 250 0 0 {name=VDD value=3.3 savecurrent=false}
C {lab_pin.sym} -700 190 0 0 {name=l13 sig_type=std_logic lab=vdd}
C {gnd.sym} -700 280 0 0 {name=g14 lab=0}
C {vsource.sym} -590 250 0 0 {name=VD0 value="pwl(0 0 50n 0 50.1n 3.3 700n 3.3 700.1n 0)" savecurrent=false}
C {lab_pin.sym} -590 190 0 0 {name=l15 sig_type=std_logic lab=d0}
C {gnd.sym} -590 280 0 0 {name=g16 lab=0}
C {vsource.sym} -480 250 0 0 {name=VD1 value="pwl(0 0 100n 0 100.1n 3.3 650n 3.3 650.1n 0)" savecurrent=false}
C {lab_pin.sym} -480 190 0 0 {name=l17 sig_type=std_logic lab=d1}
C {gnd.sym} -480 280 0 0 {name=g18 lab=0}
C {vsource.sym} -370 250 0 0 {name=VD2 value="pwl(0 0 150n 0 150.1n 3.3 600n 3.3 600.1n 0)" savecurrent=false}
C {lab_pin.sym} -370 190 0 0 {name=l19 sig_type=std_logic lab=d2}
C {gnd.sym} -370 280 0 0 {name=g20 lab=0}
C {vsource.sym} -260 250 0 0 {name=VD3 value="pwl(0 0 200n 0 200.1n 3.3 550n 3.3 550.1n 0)" savecurrent=false}
C {lab_pin.sym} -260 190 0 0 {name=l21 sig_type=std_logic lab=d3}
C {gnd.sym} -260 280 0 0 {name=g22 lab=0}
C {vsource.sym} -150 250 0 0 {name=VD4 value="pwl(0 0 250n 0 250.1n 3.3 500n 3.3 500.1n 0)" savecurrent=false}
C {lab_pin.sym} -150 190 0 0 {name=l23 sig_type=std_logic lab=d4}
C {gnd.sym} -150 280 0 0 {name=g24 lab=0}
C {vsource.sym} -40 250 0 0 {name=VD5 value="pwl(0 0 300n 0 300.1n 3.3 450n 3.3 450.1n 0)" savecurrent=false}
C {lab_pin.sym} -40 190 0 0 {name=l25 sig_type=std_logic lab=d5}
C {gnd.sym} -40 280 0 0 {name=g26 lab=0}
C {vsource.sym} 70 250 0 0 {name=VD6 value="pwl(0 0 350n 0 350.1n 3.3 400n 3.3 400.1n 0)" savecurrent=false}
C {lab_pin.sym} 70 190 0 0 {name=l27 sig_type=std_logic lab=d6}
C {gnd.sym} 70 280 0 0 {name=g28 lab=0}
C {capa.sym} 350 250 0 0 {name=C1 m=1 value=10f}
C {lab_pin.sym} 350 190 0 0 {name=l29 sig_type=std_logic lab=y0}
C {gnd.sym} 350 280 0 0 {name=g30 lab=0}
C {capa.sym} 460 250 0 0 {name=C2 m=1 value=10f}
C {lab_pin.sym} 460 190 0 0 {name=l31 sig_type=std_logic lab=y1}
C {gnd.sym} 460 280 0 0 {name=g32 lab=0}
C {capa.sym} 570 250 0 0 {name=C3 m=1 value=10f}
C {lab_pin.sym} 570 190 0 0 {name=l33 sig_type=std_logic lab=y2}
C {gnd.sym} 570 280 0 0 {name=g34 lab=0}
