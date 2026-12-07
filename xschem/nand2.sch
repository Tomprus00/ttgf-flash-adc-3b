v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 200 160 200 200 {lab=#net1}
N 200 260 200 300 {lab=vss}
N 200 300 200 330 {lab=vss}
N 200 230 260 230 {lab=vss}
N 260 230 260 290 {lab=vss}
N 200 290 260 290 {lab=vss}
N 200 130 260 130 {lab=vss}
N 260 130 260 230 {lab=vss}
N 140 20 140 50 {lab=out}
N 140 50 330 50 {lab=out}
N 330 20 330 50 {lab=out}
N 200 50 200 100 {lab=out}
N 40 -10 100 -10 {lab=a}
N 370 -10 430 -10 {lab=b}
N 330 50 430 50 {lab=out}
N 140 -40 330 -40 {lab=vdd}
N 230 -110 230 -40 {lab=vdd}
N 60 -10 60 60 {lab=a}
N 60 60 130 60 {lab=a}
N 130 60 130 130 {lab=a}
N 390 -10 390 170 {lab=b}
N 120 170 390 170 {lab=b}
N 360 50 360 100 {lab=out}
N 120 170 120 230 {lab=b}
N 120 230 160 230 {lab=b}
N 130 130 160 130 {lab=a}
N 190 -80 230 -80 {lab=vdd}
C {iopin.sym} 230 -110 0 0 {name=p2 lab=vdd}
C {iopin.sym} 200 330 0 0 {name=p3 lab=vss}
C {opin.sym} 430 50 0 0 {name=p4 lab=out}
C {gf180mcu_fd_pr/pfet3_03v3.sym} 120 -10 0 0 {name=M1
L=0.28u
W=2u
body=vdd
nf=1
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
C {gf180mcu_fd_pr/pfet3_03v3.sym} 350 -10 0 1 {name=M2
L=0.28u
W=2u
body=vdd
nf=1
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
C {gf180mcu_fd_pr/nfet_03v3.sym} 180 230 0 0 {name=M3
L=0.28u
W=2u
nf=1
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
C {gf180mcu_fd_pr/nfet_03v3.sym} 180 130 0 0 {name=M4
L=0.28u
W=2u
nf=1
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
C {ipin.sym} 40 -10 0 0 {name=p7 lab=a}
C {ipin.sym} 430 -10 0 1 {name=p8 lab=b}
C {lab_pin.sym} 60 60 0 0 {name=p6 sig_type=std_logic lab=a}
C {lab_pin.sym} 120 170 0 0 {name=p9 sig_type=std_logic lab=b}
C {lab_pin.sym} 360 100 0 0 {name=p10 sig_type=std_logic lab=out}
C {lab_pin.sym} 190 -80 0 0 {name=p1 sig_type=std_logic lab=vdd}
