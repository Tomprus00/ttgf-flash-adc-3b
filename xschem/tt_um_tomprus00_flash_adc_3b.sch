v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {tt_um_tomprus00_flash_adc_3b - Tiny Tapeout GF180 top level of the 3-bit flash ADC} -700 -700 0 0 0.5 0.5 {}
T {ua[0]=VIN (only analog pin; VREFH/VREFL are made on chip from VDD)  |  uo_out[2:0]=Y2..Y0  uio_out[6:0]=D6..D0 (thermometer, debug), uio_oe[6:0]=1} -700 -640 0 0 0.3 0.3 {}
T {unused outputs tied through PDK tie cells (one per pin, so no two TT pins share a net)} 560 -560 0 0 0.3 0.3 {}
C {flash_core.sym} 0 0 0 0 {name=x1}
C {lab_pin.sym} -150 -130 0 0 {name=l1 sig_type=std_logic lab=clk}
C {lab_pin.sym} -150 -110 0 0 {name=l2 sig_type=std_logic lab=ua[0]}
C {lab_pin.sym} 150 -110 0 1 {name=l4 sig_type=std_logic lab=VDPWR}
C {lab_pin.sym} 150 -90 0 1 {name=l5 sig_type=std_logic lab=VGND}
C {lab_pin.sym} 150 -70 0 1 {name=l6 sig_type=std_logic lab=uo_out[0]}
C {lab_pin.sym} 150 -50 0 1 {name=l7 sig_type=std_logic lab=uo_out[1]}
C {lab_pin.sym} 150 -30 0 1 {name=l8 sig_type=std_logic lab=uo_out[2]}
C {lab_pin.sym} 150 -10 0 1 {name=l9 sig_type=std_logic lab=uio_out[0]}
C {lab_pin.sym} 150 10 0 1 {name=l10 sig_type=std_logic lab=uio_out[1]}
C {lab_pin.sym} 150 30 0 1 {name=l11 sig_type=std_logic lab=uio_out[2]}
C {lab_pin.sym} 150 50 0 1 {name=l12 sig_type=std_logic lab=uio_out[3]}
C {lab_pin.sym} 150 70 0 1 {name=l13 sig_type=std_logic lab=uio_out[4]}
C {lab_pin.sym} 150 90 0 1 {name=l14 sig_type=std_logic lab=uio_out[5]}
C {lab_pin.sym} 150 110 0 1 {name=l15 sig_type=std_logic lab=uio_out[6]}
C {iopin.sym} -700 -500 0 0 {name=p1 lab=VDPWR}
C {iopin.sym} -700 -460 0 0 {name=p2 lab=VGND}
C {ipin.sym} -700 -420 0 0 {name=p3 lab=ui_in[7:0]}
C {opin.sym} -700 -380 0 0 {name=p4 lab=uo_out[7:0]}
C {ipin.sym} -700 -340 0 0 {name=p5 lab=uio_in[7:0]}
C {opin.sym} -700 -300 0 0 {name=p6 lab=uio_out[7:0]}
C {opin.sym} -700 -260 0 0 {name=p7 lab=uio_oe[7:0]}
C {iopin.sym} -700 -220 0 0 {name=p8 lab=ua[7:0]}
C {ipin.sym} -700 -180 0 0 {name=p9 lab=ena}
C {ipin.sym} -700 -140 0 0 {name=p10 lab=clk}
C {ipin.sym} -700 -100 0 0 {name=p11 lab=rst_n}
C {tiel.sym} 600 -450 0 0 {name=xt0}
C {lab_pin.sym} 660 -450 0 1 {name=l17 sig_type=std_logic lab=uo_out[3]}
C {lab_pin.sym} 600 -500 0 1 {name=l18 sig_type=std_logic lab=VDPWR}
C {lab_pin.sym} 580 -500 0 0 {name=l19 sig_type=std_logic lab=VDPWR}
C {lab_pin.sym} 580 -400 0 0 {name=l20 sig_type=std_logic lab=VGND}
C {lab_pin.sym} 600 -400 0 1 {name=l21 sig_type=std_logic lab=VGND}
C {tiel.sym} 760 -450 0 0 {name=xt1}
C {lab_pin.sym} 820 -450 0 1 {name=l22 sig_type=std_logic lab=uo_out[4]}
C {lab_pin.sym} 760 -500 0 1 {name=l23 sig_type=std_logic lab=VDPWR}
C {lab_pin.sym} 740 -500 0 0 {name=l24 sig_type=std_logic lab=VDPWR}
C {lab_pin.sym} 740 -400 0 0 {name=l25 sig_type=std_logic lab=VGND}
C {lab_pin.sym} 760 -400 0 1 {name=l26 sig_type=std_logic lab=VGND}
C {tiel.sym} 920 -450 0 0 {name=xt2}
C {lab_pin.sym} 980 -450 0 1 {name=l27 sig_type=std_logic lab=uo_out[5]}
C {lab_pin.sym} 920 -500 0 1 {name=l28 sig_type=std_logic lab=VDPWR}
C {lab_pin.sym} 900 -500 0 0 {name=l29 sig_type=std_logic lab=VDPWR}
C {lab_pin.sym} 900 -400 0 0 {name=l30 sig_type=std_logic lab=VGND}
C {lab_pin.sym} 920 -400 0 1 {name=l31 sig_type=std_logic lab=VGND}
C {tiel.sym} 1080 -450 0 0 {name=xt3}
C {lab_pin.sym} 1140 -450 0 1 {name=l32 sig_type=std_logic lab=uo_out[6]}
C {lab_pin.sym} 1080 -500 0 1 {name=l33 sig_type=std_logic lab=VDPWR}
C {lab_pin.sym} 1060 -500 0 0 {name=l34 sig_type=std_logic lab=VDPWR}
C {lab_pin.sym} 1060 -400 0 0 {name=l35 sig_type=std_logic lab=VGND}
C {lab_pin.sym} 1080 -400 0 1 {name=l36 sig_type=std_logic lab=VGND}
C {tiel.sym} 1240 -450 0 0 {name=xt4}
C {lab_pin.sym} 1300 -450 0 1 {name=l37 sig_type=std_logic lab=uo_out[7]}
C {lab_pin.sym} 1240 -500 0 1 {name=l38 sig_type=std_logic lab=VDPWR}
C {lab_pin.sym} 1220 -500 0 0 {name=l39 sig_type=std_logic lab=VDPWR}
C {lab_pin.sym} 1220 -400 0 0 {name=l40 sig_type=std_logic lab=VGND}
C {lab_pin.sym} 1240 -400 0 1 {name=l41 sig_type=std_logic lab=VGND}
C {tiel.sym} 1400 -450 0 0 {name=xt5}
C {lab_pin.sym} 1460 -450 0 1 {name=l42 sig_type=std_logic lab=uio_out[7]}
C {lab_pin.sym} 1400 -500 0 1 {name=l43 sig_type=std_logic lab=VDPWR}
C {lab_pin.sym} 1380 -500 0 0 {name=l44 sig_type=std_logic lab=VDPWR}
C {lab_pin.sym} 1380 -400 0 0 {name=l45 sig_type=std_logic lab=VGND}
C {lab_pin.sym} 1400 -400 0 1 {name=l46 sig_type=std_logic lab=VGND}
C {tiel.sym} 1560 -450 0 0 {name=xt6}
C {lab_pin.sym} 1620 -450 0 1 {name=l47 sig_type=std_logic lab=uio_oe[7]}
C {lab_pin.sym} 1560 -500 0 1 {name=l48 sig_type=std_logic lab=VDPWR}
C {lab_pin.sym} 1540 -500 0 0 {name=l49 sig_type=std_logic lab=VDPWR}
C {lab_pin.sym} 1540 -400 0 0 {name=l50 sig_type=std_logic lab=VGND}
C {lab_pin.sym} 1560 -400 0 1 {name=l51 sig_type=std_logic lab=VGND}
C {tieh.sym} 600 -250 0 0 {name=xt7}
C {lab_pin.sym} 660 -250 0 1 {name=l52 sig_type=std_logic lab=uio_oe[0]}
C {lab_pin.sym} 600 -300 0 1 {name=l53 sig_type=std_logic lab=VDPWR}
C {lab_pin.sym} 580 -300 0 0 {name=l54 sig_type=std_logic lab=VDPWR}
C {lab_pin.sym} 580 -200 0 0 {name=l55 sig_type=std_logic lab=VGND}
C {lab_pin.sym} 600 -200 0 1 {name=l56 sig_type=std_logic lab=VGND}
C {tieh.sym} 760 -250 0 0 {name=xt8}
C {lab_pin.sym} 820 -250 0 1 {name=l57 sig_type=std_logic lab=uio_oe[1]}
C {lab_pin.sym} 760 -300 0 1 {name=l58 sig_type=std_logic lab=VDPWR}
C {lab_pin.sym} 740 -300 0 0 {name=l59 sig_type=std_logic lab=VDPWR}
C {lab_pin.sym} 740 -200 0 0 {name=l60 sig_type=std_logic lab=VGND}
C {lab_pin.sym} 760 -200 0 1 {name=l61 sig_type=std_logic lab=VGND}
C {tieh.sym} 920 -250 0 0 {name=xt9}
C {lab_pin.sym} 980 -250 0 1 {name=l62 sig_type=std_logic lab=uio_oe[2]}
C {lab_pin.sym} 920 -300 0 1 {name=l63 sig_type=std_logic lab=VDPWR}
C {lab_pin.sym} 900 -300 0 0 {name=l64 sig_type=std_logic lab=VDPWR}
C {lab_pin.sym} 900 -200 0 0 {name=l65 sig_type=std_logic lab=VGND}
C {lab_pin.sym} 920 -200 0 1 {name=l66 sig_type=std_logic lab=VGND}
C {tieh.sym} 1080 -250 0 0 {name=xt10}
C {lab_pin.sym} 1140 -250 0 1 {name=l67 sig_type=std_logic lab=uio_oe[3]}
C {lab_pin.sym} 1080 -300 0 1 {name=l68 sig_type=std_logic lab=VDPWR}
C {lab_pin.sym} 1060 -300 0 0 {name=l69 sig_type=std_logic lab=VDPWR}
C {lab_pin.sym} 1060 -200 0 0 {name=l70 sig_type=std_logic lab=VGND}
C {lab_pin.sym} 1080 -200 0 1 {name=l71 sig_type=std_logic lab=VGND}
C {tieh.sym} 1240 -250 0 0 {name=xt11}
C {lab_pin.sym} 1300 -250 0 1 {name=l72 sig_type=std_logic lab=uio_oe[4]}
C {lab_pin.sym} 1240 -300 0 1 {name=l73 sig_type=std_logic lab=VDPWR}
C {lab_pin.sym} 1220 -300 0 0 {name=l74 sig_type=std_logic lab=VDPWR}
C {lab_pin.sym} 1220 -200 0 0 {name=l75 sig_type=std_logic lab=VGND}
C {lab_pin.sym} 1240 -200 0 1 {name=l76 sig_type=std_logic lab=VGND}
C {tieh.sym} 1400 -250 0 0 {name=xt12}
C {lab_pin.sym} 1460 -250 0 1 {name=l77 sig_type=std_logic lab=uio_oe[5]}
C {lab_pin.sym} 1400 -300 0 1 {name=l78 sig_type=std_logic lab=VDPWR}
C {lab_pin.sym} 1380 -300 0 0 {name=l79 sig_type=std_logic lab=VDPWR}
C {lab_pin.sym} 1380 -200 0 0 {name=l80 sig_type=std_logic lab=VGND}
C {lab_pin.sym} 1400 -200 0 1 {name=l81 sig_type=std_logic lab=VGND}
C {tieh.sym} 1560 -250 0 0 {name=xt13}
C {lab_pin.sym} 1620 -250 0 1 {name=l82 sig_type=std_logic lab=uio_oe[6]}
C {lab_pin.sym} 1560 -300 0 1 {name=l83 sig_type=std_logic lab=VDPWR}
C {lab_pin.sym} 1540 -300 0 0 {name=l84 sig_type=std_logic lab=VDPWR}
C {lab_pin.sym} 1540 -200 0 0 {name=l85 sig_type=std_logic lab=VGND}
C {lab_pin.sym} 1560 -200 0 1 {name=l86 sig_type=std_logic lab=VGND}
