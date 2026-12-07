v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {sr_latch: NAND SR latch with active-low inputs (LTspice SR_NOR_Latch.asc)} -500 -320 0 0 0.4 0.4 {}
T {X1: qint = NAND(s, qb)    X2: qb = NAND(qint, r)    X3: q = buffer(qint)
s, r idle HIGH (StrongARM reset) -> latch holds; s pulses LOW -> q=1; r pulses LOW -> q=0
cross-coupling is made with net labels qint / qb} -500 -280 0 0 0.25 0.25 {}
N -200 -20 -150 -20 {lab=qb}
N -200 0 -150 0 {lab=s}
N 150 -20 200 -20 {lab=vdd}
N 150 0 200 0 {lab=qint}
N 150 20 200 20 {lab=vss}
N -200 180 -150 180 {lab=r}
N -200 200 -150 200 {lab=qint}
N 150 180 200 180 {lab=vdd}
N 150 200 200 200 {lab=qb}
N 150 220 200 220 {lab=vss}
N 300 -20 350 -20 {lab=qint}
N 650 -20 700 -20 {lab=vdd}
N 650 0 700 0 {lab=q}
N 650 20 700 20 {lab=vss}
N -500 -150 -460 -150 {lab=s}
N -500 -110 -460 -110 {lab=r}
N 860 -150 900 -150 {lab=q}
N 860 -110 900 -110 {lab=qb}
N -500 -60 -460 -60 {lab=vdd}
N -500 -20 -460 -20 {lab=vss}
C {nand2.sym} 0 0 0 0 {name=x1}
C {nand2.sym} 0 200 0 0 {name=x2}
C {buffer.sym} 500 0 0 0 {name=x3}
C {ipin.sym} -500 -150 0 0 {name=p1 lab=s}
C {ipin.sym} -500 -110 0 0 {name=p2 lab=r}
C {opin.sym} 900 -150 0 0 {name=p3 lab=q}
C {opin.sym} 900 -110 0 0 {name=p4 lab=qb}
C {iopin.sym} -500 -60 0 0 {name=p5 lab=vdd}
C {iopin.sym} -500 -20 0 0 {name=p6 lab=vss}
C {lab_pin.sym} -200 -20 0 0 {name=l0 sig_type=std_logic lab=qb}
C {lab_pin.sym} -200 0 0 0 {name=l1 sig_type=std_logic lab=s}
C {lab_pin.sym} 200 -20 0 1 {name=l2 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 200 0 0 1 {name=l3 sig_type=std_logic lab=qint}
C {lab_pin.sym} 200 20 0 1 {name=l4 sig_type=std_logic lab=vss}
C {lab_pin.sym} -200 180 0 0 {name=l5 sig_type=std_logic lab=r}
C {lab_pin.sym} -200 200 0 0 {name=l6 sig_type=std_logic lab=qint}
C {lab_pin.sym} 200 180 0 1 {name=l7 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 200 200 0 1 {name=l8 sig_type=std_logic lab=qb}
C {lab_pin.sym} 200 220 0 1 {name=l9 sig_type=std_logic lab=vss}
C {lab_pin.sym} 300 -20 0 0 {name=l10 sig_type=std_logic lab=qint}
C {lab_pin.sym} 700 -20 0 1 {name=l11 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 700 0 0 1 {name=l12 sig_type=std_logic lab=q}
C {lab_pin.sym} 700 20 0 1 {name=l13 sig_type=std_logic lab=vss}
