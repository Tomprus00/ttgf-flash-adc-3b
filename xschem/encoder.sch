v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {encoder: 7-bit thermometer code d0..d6 (d0 = lowest tap) -> 3-bit binary y2 y1 y0   (LTspice Encoder.asc; its unused inverter of d0 is left out)} -500 -460 0 0 0.4 0.4 {}
T {y2 = d3          y1 = d1.~d3 + d5          y0 = d0.~d1 + d2.~d3 + d4.~d5 + d6
kX = ~dX (inverters);  e1, e3, e5 = NAND of the 1->0 edge at codes 1, 3, 5;  NAND(NAND(a,b),NAND(c,d)) = a.b + c.d  (De Morgan)} -500 -410 0 0 0.3 0.3 {}
N -190 -20 -150 -20 {lab=d1}
N 150 -20 190 -20 {lab=vdd}
N 150 0 190 0 {lab=k1}
N 150 20 190 20 {lab=vss}
N -190 100 -150 100 {lab=d3}
N 150 100 190 100 {lab=vdd}
N 150 120 190 120 {lab=k3}
N 150 140 190 140 {lab=vss}
N -190 220 -150 220 {lab=d5}
N 150 220 190 220 {lab=vdd}
N 150 240 190 240 {lab=k5}
N 150 260 190 260 {lab=vss}
N -190 340 -150 340 {lab=d6}
N 150 340 190 340 {lab=vdd}
N 150 360 190 360 {lab=k6}
N 150 380 190 380 {lab=vss}
N 360 -20 400 -20 {lab=k1}
N 360 0 400 0 {lab=d0}
N 700 -20 740 -20 {lab=vdd}
N 700 0 740 0 {lab=e1}
N 700 20 740 20 {lab=vss}
N 360 100 400 100 {lab=k3}
N 360 120 400 120 {lab=d2}
N 700 100 740 100 {lab=vdd}
N 700 120 740 120 {lab=e3}
N 700 140 740 140 {lab=vss}
N 360 220 400 220 {lab=k5}
N 360 240 400 240 {lab=d4}
N 700 220 740 220 {lab=vdd}
N 700 240 740 240 {lab=e5}
N 700 260 740 260 {lab=vss}
N 360 460 400 460 {lab=k3}
N 360 480 400 480 {lab=d1}
N 700 460 740 460 {lab=vdd}
N 700 480 740 480 {lab=n1}
N 700 500 740 500 {lab=vss}
N 910 40 950 40 {lab=e3}
N 910 60 950 60 {lab=e1}
N 1250 40 1290 40 {lab=vdd}
N 1250 60 1290 60 {lab=o13}
N 1250 80 1290 80 {lab=vss}
N 910 280 950 280 {lab=k6}
N 910 300 950 300 {lab=e5}
N 1250 280 1290 280 {lab=vdd}
N 1250 300 1290 300 {lab=o57}
N 1250 320 1290 320 {lab=vss}
N 910 460 950 460 {lab=k5}
N 910 480 950 480 {lab=n1}
N 1250 460 1290 460 {lab=vdd}
N 1250 480 1290 480 {lab=y1}
N 1250 500 1290 500 {lab=vss}
N 1460 40 1500 40 {lab=o13}
N 1800 40 1840 40 {lab=vdd}
N 1800 60 1840 60 {lab=o13b}
N 1800 80 1840 80 {lab=vss}
N 1460 280 1500 280 {lab=o57}
N 1800 280 1840 280 {lab=vdd}
N 1800 300 1840 300 {lab=o57b}
N 1800 320 1840 320 {lab=vss}
N 2010 160 2050 160 {lab=o57b}
N 2010 180 2050 180 {lab=o13b}
N 2350 160 2390 160 {lab=vdd}
N 2350 180 2390 180 {lab=y0}
N 2350 200 2390 200 {lab=vss}
N 910 620 950 620 {lab=d3}
N 1250 620 1290 620 {lab=vdd}
N 1250 640 1290 640 {lab=y2}
N 1250 660 1290 660 {lab=vss}
N -500 -300 -460 -300 {lab=d0}
N -500 -260 -460 -260 {lab=d1}
N -500 -220 -460 -220 {lab=d2}
N -500 -180 -460 -180 {lab=d3}
N -500 -140 -460 -140 {lab=d4}
N -500 -100 -460 -100 {lab=d5}
N -500 -60 -460 -60 {lab=d6}
N 2610 -300 2650 -300 {lab=y0}
N 2610 -260 2650 -260 {lab=y1}
N 2610 -220 2650 -220 {lab=y2}
N -500 100 -460 100 {lab=vdd}
N -500 140 -460 140 {lab=vss}
C {inv.sym} 0 0 0 0 {name=xk1}
C {lab_pin.sym} -190 -20 0 0 {name=l1 sig_type=std_logic lab=d1}
C {lab_pin.sym} 190 -20 0 1 {name=l2 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 190 0 0 1 {name=l3 sig_type=std_logic lab=k1}
C {lab_pin.sym} 190 20 0 1 {name=l4 sig_type=std_logic lab=vss}
C {inv.sym} 0 120 0 0 {name=xk3}
C {lab_pin.sym} -190 100 0 0 {name=l5 sig_type=std_logic lab=d3}
C {lab_pin.sym} 190 100 0 1 {name=l6 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 190 120 0 1 {name=l7 sig_type=std_logic lab=k3}
C {lab_pin.sym} 190 140 0 1 {name=l8 sig_type=std_logic lab=vss}
C {inv.sym} 0 240 0 0 {name=xk5}
C {lab_pin.sym} -190 220 0 0 {name=l9 sig_type=std_logic lab=d5}
C {lab_pin.sym} 190 220 0 1 {name=l10 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 190 240 0 1 {name=l11 sig_type=std_logic lab=k5}
C {lab_pin.sym} 190 260 0 1 {name=l12 sig_type=std_logic lab=vss}
C {inv.sym} 0 360 0 0 {name=xk6}
C {lab_pin.sym} -190 340 0 0 {name=l13 sig_type=std_logic lab=d6}
C {lab_pin.sym} 190 340 0 1 {name=l14 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 190 360 0 1 {name=l15 sig_type=std_logic lab=k6}
C {lab_pin.sym} 190 380 0 1 {name=l16 sig_type=std_logic lab=vss}
C {nand2.sym} 550 0 0 0 {name=x6}
C {lab_pin.sym} 360 -20 0 0 {name=l17 sig_type=std_logic lab=k1}
C {lab_pin.sym} 360 0 0 0 {name=l18 sig_type=std_logic lab=d0}
C {lab_pin.sym} 740 -20 0 1 {name=l19 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 740 0 0 1 {name=l20 sig_type=std_logic lab=e1}
C {lab_pin.sym} 740 20 0 1 {name=l21 sig_type=std_logic lab=vss}
C {nand2.sym} 550 120 0 0 {name=x7}
C {lab_pin.sym} 360 100 0 0 {name=l22 sig_type=std_logic lab=k3}
C {lab_pin.sym} 360 120 0 0 {name=l23 sig_type=std_logic lab=d2}
C {lab_pin.sym} 740 100 0 1 {name=l24 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 740 120 0 1 {name=l25 sig_type=std_logic lab=e3}
C {lab_pin.sym} 740 140 0 1 {name=l26 sig_type=std_logic lab=vss}
C {nand2.sym} 550 240 0 0 {name=x9}
C {lab_pin.sym} 360 220 0 0 {name=l27 sig_type=std_logic lab=k5}
C {lab_pin.sym} 360 240 0 0 {name=l28 sig_type=std_logic lab=d4}
C {lab_pin.sym} 740 220 0 1 {name=l29 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 740 240 0 1 {name=l30 sig_type=std_logic lab=e5}
C {lab_pin.sym} 740 260 0 1 {name=l31 sig_type=std_logic lab=vss}
C {nand2.sym} 550 480 0 0 {name=x3}
C {lab_pin.sym} 360 460 0 0 {name=l32 sig_type=std_logic lab=k3}
C {lab_pin.sym} 360 480 0 0 {name=l33 sig_type=std_logic lab=d1}
C {lab_pin.sym} 740 460 0 1 {name=l34 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 740 480 0 1 {name=l35 sig_type=std_logic lab=n1}
C {lab_pin.sym} 740 500 0 1 {name=l36 sig_type=std_logic lab=vss}
C {nand2.sym} 1100 60 0 0 {name=x11}
C {lab_pin.sym} 910 40 0 0 {name=l37 sig_type=std_logic lab=e3}
C {lab_pin.sym} 910 60 0 0 {name=l38 sig_type=std_logic lab=e1}
C {lab_pin.sym} 1290 40 0 1 {name=l39 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 1290 60 0 1 {name=l40 sig_type=std_logic lab=o13}
C {lab_pin.sym} 1290 80 0 1 {name=l41 sig_type=std_logic lab=vss}
C {nand2.sym} 1100 300 0 0 {name=x12}
C {lab_pin.sym} 910 280 0 0 {name=l42 sig_type=std_logic lab=k6}
C {lab_pin.sym} 910 300 0 0 {name=l43 sig_type=std_logic lab=e5}
C {lab_pin.sym} 1290 280 0 1 {name=l44 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 1290 300 0 1 {name=l45 sig_type=std_logic lab=o57}
C {lab_pin.sym} 1290 320 0 1 {name=l46 sig_type=std_logic lab=vss}
C {nand2.sym} 1100 480 0 0 {name=x4}
C {lab_pin.sym} 910 460 0 0 {name=l47 sig_type=std_logic lab=k5}
C {lab_pin.sym} 910 480 0 0 {name=l48 sig_type=std_logic lab=n1}
C {lab_pin.sym} 1290 460 0 1 {name=l49 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 1290 480 0 1 {name=l50 sig_type=std_logic lab=y1}
C {lab_pin.sym} 1290 500 0 1 {name=l51 sig_type=std_logic lab=vss}
C {inv.sym} 1650 60 0 0 {name=x13}
C {lab_pin.sym} 1460 40 0 0 {name=l52 sig_type=std_logic lab=o13}
C {lab_pin.sym} 1840 40 0 1 {name=l53 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 1840 60 0 1 {name=l54 sig_type=std_logic lab=o13b}
C {lab_pin.sym} 1840 80 0 1 {name=l55 sig_type=std_logic lab=vss}
C {inv.sym} 1650 300 0 0 {name=x14}
C {lab_pin.sym} 1460 280 0 0 {name=l56 sig_type=std_logic lab=o57}
C {lab_pin.sym} 1840 280 0 1 {name=l57 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 1840 300 0 1 {name=l58 sig_type=std_logic lab=o57b}
C {lab_pin.sym} 1840 320 0 1 {name=l59 sig_type=std_logic lab=vss}
C {nand2.sym} 2200 180 0 0 {name=x15}
C {lab_pin.sym} 2010 160 0 0 {name=l60 sig_type=std_logic lab=o57b}
C {lab_pin.sym} 2010 180 0 0 {name=l61 sig_type=std_logic lab=o13b}
C {lab_pin.sym} 2390 160 0 1 {name=l62 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 2390 180 0 1 {name=l63 sig_type=std_logic lab=y0}
C {lab_pin.sym} 2390 200 0 1 {name=l64 sig_type=std_logic lab=vss}
C {buffer.sym} 1100 640 0 0 {name=x16}
C {lab_pin.sym} 910 620 0 0 {name=l65 sig_type=std_logic lab=d3}
C {lab_pin.sym} 1290 620 0 1 {name=l66 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 1290 640 0 1 {name=l67 sig_type=std_logic lab=y2}
C {lab_pin.sym} 1290 660 0 1 {name=l68 sig_type=std_logic lab=vss}
C {ipin.sym} -500 -300 0 0 {name=p1 lab=d0}
C {ipin.sym} -500 -260 0 0 {name=p2 lab=d1}
C {ipin.sym} -500 -220 0 0 {name=p3 lab=d2}
C {ipin.sym} -500 -180 0 0 {name=p4 lab=d3}
C {ipin.sym} -500 -140 0 0 {name=p5 lab=d4}
C {ipin.sym} -500 -100 0 0 {name=p6 lab=d5}
C {ipin.sym} -500 -60 0 0 {name=p7 lab=d6}
C {opin.sym} 2650 -300 0 0 {name=p8 lab=y0}
C {opin.sym} 2650 -260 0 0 {name=p9 lab=y1}
C {opin.sym} 2650 -220 0 0 {name=p10 lab=y2}
C {iopin.sym} -500 100 0 0 {name=p11 lab=vdd}
C {iopin.sym} -500 140 0 0 {name=p12 lab=vss}
