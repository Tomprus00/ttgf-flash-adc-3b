v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {tb_comparator: inn fixed at 1.5 V (a mid-range tap), inp ramps 1.48 -> 1.52 V in 2 us, 10 MHz clock (20 decisions).
inp < inn -> outn drops each cycle, q = 0;  inp > inn -> outp drops, q = 1.  The flip point shows the comparator offset.
The SR latch holds the decision while the comparator resets (clk low, outp = outn = vdd).} -650 -230 0 0 0.3 0.3 {}
C {comparator.sym} 0 0 0 0 {name=x1}
C {sr_latch.sym} 550 0 0 0 {name=x2}
C {code.sym} -650 370 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
"}
C {code.sym} -430 370 0 0 {name=NGSPICE only_toplevel=true
value="
.control
set wr_singlescale
set wr_vecnames
tran 20p 2u
wrdata data/tb_comparator_tran.txt v(clk) v(inp) v(inn) v(outp) v(outn) v(x1.dip) v(x1.dim) v(q)
.endc
"}
N -150 -30 -200 -30 {lab=inn}
N -150 -10 -200 -10 {lab=inp}
N -150 10 -200 10 {lab=clk}
N 150 -30 200 -30 {lab=vdd}
N 150 -10 200 -10 {lab=outp}
N 150 10 200 10 {lab=outn}
N 150 30 190 30 {lab=0}
N 190 30 190 60 {lab=0}
N 400 -30 350 -30 {lab=sp}
N 400 -10 350 -10 {lab=rn}
N 700 -30 750 -30 {lab=q}
N 700 -10 750 -10 {lab=qb}
N 700 10 750 10 {lab=vdd}
N 700 30 740 30 {lab=0}
N 740 30 740 60 {lab=0}
N -650 220 -650 190 {lab=vdd}
N -530 220 -530 190 {lab=clk}
N -410 220 -410 190 {lab=inn}
N -290 220 -290 190 {lab=inp}
N 450 220 450 190 {lab=q}
N 570 220 570 190 {lab=qb}
C {lab_pin.sym} -200 -30 0 0 {name=l1 sig_type=std_logic lab=inn}
C {lab_pin.sym} -200 -10 0 0 {name=l2 sig_type=std_logic lab=inp}
C {lab_pin.sym} -200 10 0 0 {name=l3 sig_type=std_logic lab=clk}
C {lab_pin.sym} 200 -30 0 1 {name=l4 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 200 -10 0 1 {name=l5 sig_type=std_logic lab=outp}
C {lab_pin.sym} 200 10 0 1 {name=l6 sig_type=std_logic lab=outn}
C {gnd.sym} 190 60 0 0 {name=g7 lab=0}
C {lab_pin.sym} 350 -30 0 0 {name=l8 sig_type=std_logic lab=sp}
C {lab_pin.sym} 350 -10 0 0 {name=l9 sig_type=std_logic lab=rn}
C {lab_pin.sym} 750 -30 0 1 {name=l10 sig_type=std_logic lab=q}
C {lab_pin.sym} 750 -10 0 1 {name=l11 sig_type=std_logic lab=qb}
C {lab_pin.sym} 750 10 0 1 {name=l12 sig_type=std_logic lab=vdd}
C {gnd.sym} 740 60 0 0 {name=g13 lab=0}
C {vsource.sym} -650 250 0 0 {name=VDD value=3.3 savecurrent=false}
C {lab_pin.sym} -650 190 0 0 {name=l14 sig_type=std_logic lab=vdd}
C {gnd.sym} -650 280 0 0 {name=g15 lab=0}
C {vsource.sym} -530 250 0 0 {name=VCK value="pulse(0 3.3 0 100p 100p 49.9n 100n)" savecurrent=false}
C {lab_pin.sym} -530 190 0 0 {name=l16 sig_type=std_logic lab=clk}
C {gnd.sym} -530 280 0 0 {name=g17 lab=0}
C {vsource.sym} -410 250 0 0 {name=VN value=1.5 savecurrent=false}
C {lab_pin.sym} -410 190 0 0 {name=l18 sig_type=std_logic lab=inn}
C {gnd.sym} -410 280 0 0 {name=g19 lab=0}
C {vsource.sym} -290 250 0 0 {name=VP value="pwl(0 1.48 2u 1.52)" savecurrent=false}
C {lab_pin.sym} -290 190 0 0 {name=l20 sig_type=std_logic lab=inp}
C {gnd.sym} -290 280 0 0 {name=g21 lab=0}
C {capa.sym} 450 250 0 0 {name=C1 m=1 value=10f}
C {lab_pin.sym} 450 190 0 0 {name=l22 sig_type=std_logic lab=q}
C {gnd.sym} 450 280 0 0 {name=g23 lab=0}
C {capa.sym} 570 250 0 0 {name=C2 m=1 value=10f}
C {lab_pin.sym} 570 190 0 0 {name=l24 sig_type=std_logic lab=qb}
C {gnd.sym} 570 280 0 0 {name=g25 lab=0}
C {buffer.sym} 200 -420 0 0 {name=xb1}
N 50 -440 10 -440 {lab=outp}
C {lab_pin.sym} 10 -440 0 0 {name=l101 sig_type=std_logic lab=outp}
N 350 -440 390 -440 {lab=vdd}
C {lab_pin.sym} 390 -440 0 1 {name=l102 sig_type=std_logic lab=vdd}
N 350 -420 390 -420 {lab=sp}
C {lab_pin.sym} 390 -420 0 1 {name=l103 sig_type=std_logic lab=sp}
N 350 -400 390 -400 {lab=0}
N 390 -400 390 -370 {lab=0}
C {gnd.sym} 390 -370 0 0 {name=g104 lab=0}
C {buffer.sym} 200 -320 0 0 {name=xb2}
N 50 -340 10 -340 {lab=outn}
C {lab_pin.sym} 10 -340 0 0 {name=l105 sig_type=std_logic lab=outn}
N 350 -340 390 -340 {lab=vdd}
C {lab_pin.sym} 390 -340 0 1 {name=l106 sig_type=std_logic lab=vdd}
N 350 -320 390 -320 {lab=rn}
C {lab_pin.sym} 390 -320 0 1 {name=l107 sig_type=std_logic lab=rn}
N 350 -300 390 -300 {lab=0}
N 390 -300 390 -270 {lab=0}
C {gnd.sym} 390 -270 0 0 {name=g108 lab=0}
T {Output buffers: give outp and outn identical, state-independent loads (the NAND latch inputs alone load the two sides unequally -> stuck decision)} -650 -500 0 0 0.3 0.3 {}
