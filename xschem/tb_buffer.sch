v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {tb_buffer: degraded input (0.8 V / 2.4 V levels, 2 ns edges) -> buffer restores full 0 / 3.3 V swing and sharp edges; dc sweep = buffer VTC} -220 -260 0 0 0.4 0.4 {}
N 260 -180 260 -70 {lab=vdd}
N -100 -180 260 -180 {lab=vdd}
N -100 -180 -100 -170 {lab=vdd}
N -210 -70 -40 -70 {lab=in}
N -210 -70 -210 -30 {lab=in}
N 270 -30 270 -0 {lab=0}
N 260 -30 270 -30 {lab=0}
N 260 -50 330 -50 {lab=out}
N 310 -100 310 -50 {lab=out}
C {buffer.sym} 110 -50 0 0 {name=x1}
C {vsource.sym} -100 -140 0 0 {name=VDD value=3.3 savecurrent=false}
C {vsource.sym} -210 0 0 0 {name=VIN value="pulse(0.8 2.4 1n 2n 2n 8n 20n)" savecurrent=false}
C {capa.sym} 330 -20 0 0 {name=C1
m=1
value=10f
footprint=1206
device="ceramic capacitor"}
C {gnd.sym} 330 10 0 0 {name=l1 lab=0}
C {lab_pin.sym} -210 -70 0 0 {name=p1 sig_type=std_logic lab=in}
C {gnd.sym} -100 -110 0 0 {name=l2 lab=0}
C {gnd.sym} -210 30 0 0 {name=l3 lab=0}
C {lab_pin.sym} 260 -150 0 0 {name=p2 sig_type=std_logic lab=vdd}
C {gnd.sym} 270 0 0 0 {name=l4 lab=0}
C {lab_pin.sym} 310 -100 0 0 {name=p3 sig_type=std_logic lab=out}
C {code.sym} 60 50 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
"}
C {code.sym} -120 70 0 0 {name=NGSPICE only_toplevel=true
value="
.control
set wr_singlescale
set wr_vecnames
tran 10p 60n
wrdata data/tb_buffer_tran.txt v(in) v(x1.mid) v(out)
dc VIN 0 3.3 0.005
wrdata data/tb_buffer_dc.txt v(in) v(x1.mid) v(out)
.endc
"}
