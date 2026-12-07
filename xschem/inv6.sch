v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {inv6: 6x inverter (Wp 12u nf=4, Wn 6u nf=2) - clock driver stage} 60 -200 0 0 0.3 0.3 {}
N 80 10 170 10 {lab=in}
N 180 -60 180 10 {lab=in}
N 170 10 180 10 {lab=in}
N 180 10 180 70 {lab=in}
N 220 -30 220 40 {lab=out}
N 220 10 330 10 {lab=out}
N 220 100 220 140 {lab=vss}
N 220 140 230 140 {lab=vss}
N 220 -110 220 -90 {lab=vdd}
N 220 -110 250 -110 {lab=vdd}
N 220 70 290 70 {lab=vss}
N 290 70 290 120 {lab=vss}
N 220 120 290 120 {lab=vss}
N 220 -60 290 -60 {lab=vdd}
N 220 -100 290 -100 {lab=vdd}
N 290 -100 290 -60 {lab=vdd}
C {gf180mcu_fd_pr/pfet_03v3.sym} 200 -60 0 0 {name=M1
L=0.28u
W=12u
nf=4
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_03v3
spiceprefix=X
}
C {gf180mcu_fd_pr/nfet_03v3.sym} 200 70 0 0 {name=M2
L=0.28u
W=6u
nf=2
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_03v3
spiceprefix=X
}
C {ipin.sym} 80 10 0 0 {name=p1 lab=in}
C {iopin.sym} 250 -110 0 0 {name=p2 lab=vdd}
C {iopin.sym} 230 140 0 0 {name=p3 lab=vss}
C {opin.sym} 330 10 0 0 {name=p4 lab=out}
