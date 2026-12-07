v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 620 120 620 250 {lab=t6}
N 620 310 620 430 {lab=t5}
N 620 490 620 620 {lab=t4}
N 620 680 620 790 {lab=t3}
N 620 850 620 980 {lab=t2}
N 620 1040 620 1160 {lab=t1}
N 620 1220 620 1350 {lab=t0}
N 640 1190 640 1380 {lab=vss}
N 640 1010 640 1190 {lab=vss}
N 640 820 640 1010 {lab=vss}
N 640 650 640 820 {lab=vss}
N 640 460 640 650 {lab=vss}
N 640 280 640 460 {lab=vss}
N 640 90 640 280 {lab=vss}
N 620 1410 620 1470 {lab=vrefl}
N 620 0 620 60 {lab=vrefh}
N 400 230 440 230 {lab=vss}
N 900 170 930 170 {lab=t6}
N 900 210 930 210 {lab=t5}
N 900 250 930 250 {lab=t4}
N 900 290 930 290 {lab=t3}
N 900 330 930 330 {lab=t2}
N 900 370 930 370 {lab=t1}
N 900 410 930 410 {lab=t0}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 620 1380 2 0 {name=R1
W=2e-6
L=\{Lu\}
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 620 1190 2 0 {name=R2
W=2e-6
L=\{Lu\}
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 620 1010 2 0 {name=R3
W=2e-6
L=\{Lu\}
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 620 820 2 0 {name=R4
W=2e-6
L=\{Lu\}
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 620 650 2 0 {name=R5
W=2e-6
L=\{Lu\}
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 620 460 2 0 {name=R6
W=2e-6
L=\{Lu\}
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 620 280 2 0 {name=R7
W=2e-6
L=\{Lu\}
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 620 90 2 0 {name=R8
W=2e-6
L=\{Lu\}
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {lab_pin.sym} 640 130 2 0 {name=p1 sig_type=std_logic lab=vss}
C {lab_pin.sym} 620 180 2 1 {name=p2 sig_type=std_logic lab=t6}
C {lab_pin.sym} 620 370 2 1 {name=p3 sig_type=std_logic lab=t5}
C {lab_pin.sym} 620 550 2 1 {name=p4 sig_type=std_logic lab=t4}
C {lab_pin.sym} 620 730 2 1 {name=p5 sig_type=std_logic lab=t3}
C {lab_pin.sym} 620 910 2 1 {name=p6 sig_type=std_logic lab=t2}
C {lab_pin.sym} 620 1100 2 1 {name=p7 sig_type=std_logic lab=t1}
C {lab_pin.sym} 620 1280 2 1 {name=p8 sig_type=std_logic lab=t0}
C {iopin.sym} 620 1470 0 0 {name=p9 lab=vrefl}
C {iopin.sym} 620 0 0 0 {name=p10 lab=vrefh}
C {iopin.sym} 400 230 0 1 {name=p11 lab=vss}
C {lab_pin.sym} 440 230 2 0 {name=p12 sig_type=std_logic lab=vss}
C {opin.sym} 930 170 0 0 {name=p13 lab=t6}
C {lab_pin.sym} 900 170 2 1 {name=p14 sig_type=std_logic lab=t6}
C {opin.sym} 930 210 0 0 {name=p15 lab=t5}
C {lab_pin.sym} 900 210 2 1 {name=p16 sig_type=std_logic lab=t5}
C {opin.sym} 930 250 0 0 {name=p17 lab=t4}
C {lab_pin.sym} 900 250 2 1 {name=p18 sig_type=std_logic lab=t4}
C {opin.sym} 930 290 0 0 {name=p19 lab=t3}
C {lab_pin.sym} 900 290 2 1 {name=p20 sig_type=std_logic lab=t3}
C {opin.sym} 930 330 0 0 {name=p21 lab=t2}
C {lab_pin.sym} 900 330 2 1 {name=p22 sig_type=std_logic lab=t2}
C {opin.sym} 930 370 0 0 {name=p23 lab=t1}
C {lab_pin.sym} 900 370 2 1 {name=p24 sig_type=std_logic lab=t1}
C {opin.sym} 930 410 0 0 {name=p25 lab=t0}
C {lab_pin.sym} 900 410 2 1 {name=p26 sig_type=std_logic lab=t0}
