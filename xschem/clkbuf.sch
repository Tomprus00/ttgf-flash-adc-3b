v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {clkbuf: unit inverter -> 6x inverter. Drives clk of 7 comparators (~85 fF) + local wire; sized for 185 fF worst case} -200 -160 0 0 0.4 0.4 {}
N -200 -20 -150 -20 {lab=in}
N 150 0 200 0 {lab=mid}
N 200 -20 200 0 {lab=mid}
N 200 -20 250 -20 {lab=mid}
N 150 -20 170 -20 {lab=vdd}
N 170 -80 170 -20 {lab=vdd}
N 150 20 170 20 {lab=vss}
N 170 20 170 80 {lab=vss}
N 550 -20 590 -20 {lab=vdd}
N 550 0 640 0 {lab=out}
N 550 20 590 20 {lab=vss}
C {inv.sym} 0 0 0 0 {name=x1}
C {inv6.sym} 400 0 0 0 {name=x2}
C {ipin.sym} -200 -20 0 0 {name=p1 lab=in}
C {opin.sym} 640 0 0 0 {name=p2 lab=out}
C {iopin.sym} 170 -80 0 0 {name=p3 lab=vdd}
C {iopin.sym} 170 80 0 0 {name=p4 lab=vss}
C {lab_pin.sym} 200 0 0 1 {name=p5 sig_type=std_logic lab=mid}
C {lab_pin.sym} 590 -20 0 1 {name=p6 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 590 20 0 1 {name=p7 sig_type=std_logic lab=vss}
