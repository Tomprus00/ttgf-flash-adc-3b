v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 200 -40 200 -0 {lab=0}
N 190 -40 200 -40 {lab=0}
N 200 -60 280 -60 {lab=out}
N 190 -60 200 -60 {lab=out}
N 280 -60 280 -20 {lab=out}
N 190 -80 230 -80 {lab=vdd}
N 230 -180 230 -80 {lab=vdd}
N 230 -180 280 -180 {lab=vdd}
N -350 -150 -110 -150 {lab=a}
N -110 -150 -110 -80 {lab=a}
N -350 -40 -110 -40 {lab=a}
N -110 -60 -110 -40 {lab=a}
N -110 -50 -110 10 {lab=a}
C {nand2.sym} 40 -60 0 0 {name=x1}
C {vsource.sym} -350 -120 0 0 {name=V1 value="pulse(0 3.3 20n 100p 100p 20n 40n)" savecurrent=false}
C {capa.sym} 280 10 0 0 {name=C1
m=1
value=10f
footprint=1206
device="ceramic capacitor"}
C {lab_pin.sym} 280 -60 0 1 {name=p1 sig_type=std_logic lab=out}
C {gnd.sym} 200 0 0 0 {name=l1 lab=0}
C {vsource.sym} -350 -10 0 0 {name=V2 value="pulse(0 3.3 40n 100p 100p 40n 80n)" savecurrent=false}
C {vsource.sym} 280 -150 0 0 {name=V3 value=3.3 savecurrent=false}
C {gnd.sym} 280 40 0 0 {name=l2 lab=0}
C {gnd.sym} 280 -120 0 0 {name=l3 lab=0}
C {gnd.sym} -350 20 0 0 {name=l4 lab=0}
C {gnd.sym} -350 -90 0 0 {name=l5 lab=0}
C {lab_pin.sym} -110 -150 0 1 {name=p2 sig_type=std_logic lab=b}
C {lab_pin.sym} -110 10 0 1 {name=p3 sig_type=std_logic lab=a}
C {lab_pin.sym} 230 -180 0 0 {name=p4 sig_type=std_logic lab=vdd}
C {code.sym} 170 100 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
"}
C {code.sym} 10 100 0 0 {name=NGSPICE only_toplevel=true
value="
.control
set wr_singlescale
set wr_vecnames
tran 10p 100n
wrdata data/tb_nand2_tran.txt v(a) v(b) v(out)
.endc
"}
