v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 130 150 230 150 {lab=vss}
N 230 80 230 150 {lab=vss}
N 230 -40 230 20 {lab=t}
N 230 50 270 50 {lab=vss}
N 270 50 270 100 {lab=vss}
N 230 100 270 100 {lab=vss}
N -190 150 130 150 {lab=vss}
N 100 50 190 50 {lab=clk}
N -20 -120 30 -120 {lab=vss}
N 30 -120 30 150 {lab=vss}
N -20 -90 -20 -50 {lab=t}
N -20 -50 230 -50 {lab=t}
N 230 -50 230 -40 {lab=t}
N -100 -120 -60 -120 {lab=inp}
N 400 -120 470 -120 {lab=vss}
N 400 -120 400 150 {lab=vss}
N 230 150 400 150 {lab=vss}
N 230 -50 470 -50 {lab=t}
N 470 -90 470 -50 {lab=t}
N 510 -120 560 -120 {lab=inn}
N -20 -220 -20 -150 {lab=dip}
N 470 -200 470 -150 {lab=dim}
N 470 -220 470 -200 {lab=dim}
N -20 -330 -20 -220 {lab=dip}
N -20 -470 -20 -390 {lab=outp}
N -60 -430 -60 -360 {lab=outn}
N 450 -460 450 -350 {lab=outp}
N 450 -470 450 -460 {lab=outp}
N -20 -470 450 -470 {lab=outp}
N 410 -440 410 -380 {lab=outn}
N -60 -440 410 -440 {lab=outn}
N -60 -440 -60 -430 {lab=outn}
N 410 -530 410 -440 {lab=outn}
N -20 -530 -20 -470 {lab=outp}
N 410 -320 410 -220 {lab=dim}
N 410 -220 470 -220 {lab=dim}
N 190 -800 190 -670 {lab=vdd}
N -40 -670 190 -670 {lab=vdd}
N 190 -670 390 -670 {lab=vdd}
N -40 -700 190 -700 {lab=vdd}
N 190 -700 390 -700 {lab=vdd}
N -40 -640 -40 -530 {lab=outp}
N -40 -530 -20 -530 {lab=outp}
N 390 -640 390 -530 {lab=outn}
N 390 -530 410 -530 {lab=outn}
N -80 -670 -80 -600 {lab=outn}
N -80 -600 390 -600 {lab=outn}
N 430 -670 430 -570 {lab=outp}
N -40 -570 430 -570 {lab=outp}
N 30 -360 30 -120 {lab=vss}
N -20 -360 30 -360 {lab=vss}
N 400 -350 400 -120 {lab=vss}
N 400 -350 410 -350 {lab=vss}
N -260 -540 -200 -540 {lab=vdd}
N -330 -540 -300 -540 {lab=clk}
N 550 -530 610 -530 {lab=vdd}
N 650 -530 680 -530 {lab=clk}
N -260 -610 -260 -570 {lab=vdd}
N 610 -600 610 -560 {lab=vdd}
N -240 -290 -180 -290 {lab=vdd}
N -310 -290 -280 -290 {lab=clk}
N -240 -360 -240 -320 {lab=vdd}
N 530 -310 590 -310 {lab=vdd}
N 630 -310 660 -310 {lab=clk}
N 590 -380 590 -340 {lab=vdd}
N -260 -510 -20 -510 {lab=outp}
N -240 -260 -20 -260 {lab=dip}
N 410 -500 610 -500 {lab=outn}
N 410 -280 590 -280 {lab=dim}
N 410 -410 500 -410 {lab=outn}
N -110 -410 -20 -410 {lab=outp}
C {gf180mcu_fd_pr/nfet_03v3.sym} 210 50 0 0 {name=M_TAIL
L=0.28u
W=4u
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
C {iopin.sym} 190 -800 0 0 {name=p2 lab=vdd}
C {opin.sym} 500 -410 0 0 {name=p3 lab=outn}
C {ipin.sym} 100 50 0 0 {name=p4 lab=clk}
C {lab_pin.sym} 230 -40 0 0 {name=p5 sig_type=std_logic lab=t}
C {gf180mcu_fd_pr/nfet_03v3.sym} -40 -120 0 0 {name=M1
L=0.5u
W=4u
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
C {ipin.sym} -100 -120 0 0 {name=p6 lab=inp}
C {gf180mcu_fd_pr/nfet_03v3.sym} 490 -120 0 1 {name=M2
L=0.5u
W=4u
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
C {ipin.sym} 560 -120 0 1 {name=p7 lab=inn}
C {lab_pin.sym} -20 -220 0 0 {name=p8 sig_type=std_logic lab=dip}
C {lab_pin.sym} 470 -220 0 1 {name=p9 sig_type=std_logic lab=dim}
C {gf180mcu_fd_pr/nfet_03v3.sym} -40 -360 0 0 {name=M3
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
C {gf180mcu_fd_pr/nfet_03v3.sym} 430 -350 0 1 {name=M4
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
C {gf180mcu_fd_pr/pfet_03v3.sym} -60 -670 0 0 {name=M6
L=0.28u
W=4u
nf=2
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
C {gf180mcu_fd_pr/pfet_03v3.sym} 410 -670 0 1 {name=M5
L=0.28u
W=4u
nf=2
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
C {gf180mcu_fd_pr/pfet_03v3.sym} -280 -540 0 0 {name=M7
L=0.28u
W=1u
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
C {lab_pin.sym} -200 -540 0 1 {name=p13 sig_type=std_logic lab=vdd}
C {lab_pin.sym} -330 -540 0 0 {name=p14 sig_type=std_logic lab=clk}
C {gf180mcu_fd_pr/pfet_03v3.sym} 630 -530 0 1 {name=M8
L=0.28u
W=1u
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
C {lab_pin.sym} 550 -530 0 0 {name=p15 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 680 -530 0 1 {name=p16 sig_type=std_logic lab=clk}
C {lab_pin.sym} -260 -610 0 1 {name=p17 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 610 -600 0 1 {name=p18 sig_type=std_logic lab=vdd}
C {gf180mcu_fd_pr/pfet_03v3.sym} -260 -290 0 0 {name=M9
L=0.28u
W=1u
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
C {lab_pin.sym} -180 -290 0 1 {name=p19 sig_type=std_logic lab=vdd}
C {lab_pin.sym} -310 -290 0 0 {name=p20 sig_type=std_logic lab=clk}
C {lab_pin.sym} -240 -360 0 1 {name=p21 sig_type=std_logic lab=vdd}
C {gf180mcu_fd_pr/pfet_03v3.sym} 610 -310 0 1 {name=M10
L=0.28u
W=1u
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
C {lab_pin.sym} 530 -310 0 0 {name=p22 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 660 -310 0 1 {name=p23 sig_type=std_logic lab=clk}
C {lab_pin.sym} 590 -380 0 1 {name=p24 sig_type=std_logic lab=vdd}
C {iopin.sym} -190 150 0 1 {name=p12 lab=vss}
C {opin.sym} -110 -410 0 1 {name=p1 lab=outp}
C {gf180mcu_fd_pr/nfet_03v3.sym} 850 0 0 0 {name=M_CAP
L=4u
W=16u
nf=1
m=4
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_03v3
spiceprefix=X
}
C {lab_pin.sym} 830 0 0 0 {name=lcap1 sig_type=std_logic lab=inn}
C {lab_pin.sym} 870 -30 0 1 {name=lcap2 sig_type=std_logic lab=vss}
C {lab_pin.sym} 870 0 0 1 {name=lcap3 sig_type=std_logic lab=vss}
C {lab_pin.sym} 870 30 0 1 {name=lcap4 sig_type=std_logic lab=vss}
T {M_CAP: 1 pF tap reservoir as 4 fingers W16/L4 (same area as one 16x16). A 16 um long channel has ~1 kOhm series R -> ~1 ns RC, too slow for the 0.3 ns kick (segmented sim 2026-12-07)} 700 120 0 0 0.25 0.25 {}
