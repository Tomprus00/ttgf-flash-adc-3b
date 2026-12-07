v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
B 2 510 -170 1310 230 {flags=graph
y1=0
y2=3.3
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=4e-06
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node="clk"
color="3"
dataset=-1
unitx=1
logx=0
logy=0
rawfile=$netlist_dir/tb_flash.raw
sim_type=tran
autoload=1}
B 2 510 240 1310 640 {flags=graph
y1=1.0
y2=2.1
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=4e-06
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node="vin
x1.t3"
color="19 14"
dataset=-1
unitx=1
logx=0
logy=0
rawfile=$netlist_dir/tb_flash.raw
sim_type=tran
autoload=1}
B 2 510 650 1310 1050 {flags=graph
y1=0
y2=3.3
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=4e-06
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node="x1.op3"
color="19"
dataset=-1
unitx=1
logx=0
logy=0
rawfile=$netlist_dir/tb_flash.raw
sim_type=tran
autoload=1}
B 2 510 1060 1310 1460 {flags=graph
y1=0
y2=3.3
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=4e-06
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node="x1.s3"
color="19"
dataset=-1
unitx=1
logx=0
logy=0
rawfile=$netlist_dir/tb_flash.raw
sim_type=tran
autoload=1}
B 2 510 1470 1310 1870 {flags=graph
y1=0
y2=1.9
ypos1=0.1
ypos2=2
digital=1
divy=5
subdivy=1
unity=1
x1=0
x2=4e-06
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node="code;y2,y1,y0
d3
d2
d1
d0"
color="19 19 19 19 19"
dataset=-1
unitx=1
logx=0
logy=0
rawfile=$netlist_dir/tb_flash.raw
sim_type=tran
autoload=1}
B 2 510 1880 1310 2280 {flags=graph
y1=0
y2=3.3
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=4e-06
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node="x1.op2"
color="19"
dataset=-1
unitx=1
logx=0
logy=0
rawfile=$netlist_dir/tb_flash.raw
sim_type=tran
autoload=1}
B 2 1320 1470 2120 1870 {flags=graph
y1=0
y2=1.9
ypos1=0.1
ypos2=2
digital=1
divy=5
subdivy=1
unity=1
x1=0
x2=4e-06
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node="code;y2,y1,y0
d3
d2
d1
d0"
color="19 19 19 19 19"
dataset=-1
unitx=1
logx=0
logy=0
rawfile=$netlist_dir/tb_flash.raw
sim_type=tran
autoload=1}
B 2 1320 1880 2120 2280 {flags=graph
y1=0
y2=3.3
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=4e-06
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node="x1.op0"
color="19"
dataset=-1
unitx=1
logx=0
logy=0
rawfile=$netlist_dir/tb_flash.raw
sim_type=tran
autoload=1}
B 2 510 -900 1710 -200 {flags=graph
y1=1.0
y2=2.1
ypos1=0
ypos2=2
divy=11
subdivy=1
unity=1
x1=0
x2=4e-06
divx=8
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node="vin
\\"t3 threshold 1.55 V;vin 0 * 1.55 +\\"
\\"d3 (scaled);d3 3.3 / 0.3 * 1.05 +\\""
color="19 7 6"
dataset=-1
unitx=1
logx=0
logy=0
rawfile=$netlist_dir/tb_flash.raw
sim_type=tran
autoload=1}
B 2 1900 -900 3100 -450 {flags=graph
y1=1.05
y2=1.4
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=8.998e-07
x2=9.012e-07
divx=7
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node="\\"inp (= vin);vin\\"
\\"inn (= x1.t1);x1.t1\\""
color="19 7"
dataset=-1
unitx=1
logx=0
logy=0
rawfile=$netlist_dir/tb_flash.raw
sim_type=tran
autoload=1}
B 2 1900 -440 3100 10 {flags=graph
y1=0
y2=3.3
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=8.998e-07
x2=9.012e-07
divx=7
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node="clk
x1.xc1.t"
color="10 6"
dataset=-1
unitx=1
logx=0
logy=0
rawfile=$netlist_dir/tb_flash.raw
sim_type=tran
autoload=1}
B 2 1900 20 3100 470 {flags=graph
y1=0
y2=3.5
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=8.998e-07
x2=9.012e-07
divx=7
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node="x1.xc1.dip
x1.xc1.dim"
color="19 7"
dataset=-1
unitx=1
logx=0
logy=0
rawfile=$netlist_dir/tb_flash.raw
sim_type=tran
autoload=1}
B 2 1900 480 3100 930 {flags=graph
y1=0
y2=3.5
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=8.998e-07
x2=9.012e-07
divx=7
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node="x1.op1
x1.on1"
color="19 7"
dataset=-1
unitx=1
logx=0
logy=0
rawfile=$netlist_dir/tb_flash.raw
sim_type=tran
autoload=1}
B 2 1890 -1330 2690 -930 {flags=graph
y1=1.0
y2=2.1
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=4e-06
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node="vin"
color="19 14"
dataset=-1
unitx=1
logx=0
logy=0
rawfile=$netlist_dir/tb_flash.raw
sim_type=tran
autoload=1}
N 150 -130 200 -130 {lab=vrefh}
N 150 -110 200 -110 {lab=vdd}
N 150 -90 200 -90 {lab=0}
N 150 -70 200 -70 {lab=y0}
N 150 -50 200 -50 {lab=y1}
N 150 -30 200 -30 {lab=y2}
N 150 -10 200 -10 {lab=d0}
N 150 10 200 10 {lab=d1}
N 150 30 200 30 {lab=d2}
N 150 50 200 50 {lab=d3}
N 150 70 200 70 {lab=d4}
N 150 90 200 90 {lab=d5}
N 150 110 200 110 {lab=d6}
N 150 130 200 130 {lab=vrefl}
N -200 -130 -150 -130 {lab=clk}
N -200 -110 -150 -110 {lab=vin}
N -700 290 -700 320 {lab=vdd}
N -570 290 -570 320 {lab=clk}
N -440 290 -440 320 {lab=vin_gen}
N -310 260 -310 320 {lab=vrefh_src}
N -180 260 -180 320 {lab=vrefl_src}
C {flash_core.sym} 0 0 0 0 {name=x1}
C {res.sym} -1000 300 0 0 {name=RGEN value=50 footprint=1206 device=resistor m=1}
C {lab_pin.sym} -1000 270 0 0 {name=l40 sig_type=std_logic lab=vin_src}
C {lab_pin.sym} -1000 330 0 0 {name=l41 sig_type=std_logic lab=vin_gen}
C {capa.sym} -900 300 0 0 {name=CPAD m=1 value=5p footprint=1206 device="ceramic capacitor"}
C {lab_pin.sym} -900 270 0 0 {name=l42 sig_type=std_logic lab=vin_src}
C {lab_pin.sym} -900 330 0 0 {name=l43 sig_type=std_logic lab=0}
C {res.sym} -800 300 0 0 {name=RPV value=500 footprint=1206 device=resistor m=1}
C {lab_pin.sym} -800 270 0 0 {name=l44 sig_type=std_logic lab=vin}
C {lab_pin.sym} -800 330 0 0 {name=l45 sig_type=std_logic lab=vin_src}
T {VIN path: generator 50 ohm -> pad 5 pF -> 500 ohm TT path -> chip vin} -1060 190 0 0 0.25 0.25 {}
C {code.sym} -260 480 0 0 {name=LOADS only_toplevel=true
value="
* clk: TT mux edge 1 ns (VCK) + ~670 um worst-case wire to our clock buffer
CWCLK clk 0 100f
* outputs: TT output mux + wire to the top edge
CLY0 y0 0 100f
CLY1 y1 0 100f
CLY2 y2 0 100f
CLD0 d0 0 100f
CLD1 d1 0 100f
CLD2 d2 0 100f
CLD3 d3 0 100f
CLD4 d4 0 100f
CLD5 d5 0 100f
CLD6 d6 0 100f
"}
C {lab_pin.sym} -310 290 0 0 {name=l22 sig_type=std_logic lab=vrefh_src}
C {lab_pin.sym} -180 290 0 0 {name=l23 sig_type=std_logic lab=vrefl_src}
C {res.sym} -310 230 0 0 {name=RPH value=500 footprint=1206 device=resistor m=1}
C {res.sym} -180 230 0 0 {name=RPL value=500 footprint=1206 device=resistor m=1}
T {500 ohm = TT analog pad path (switches + routing)} -360 150 0 0 0.25 0.25 {}
C {lab_pin.sym} 200 -130 0 1 {name=l1 sig_type=std_logic lab=vrefh}
C {lab_pin.sym} 200 -110 0 1 {name=l2 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 200 -90 0 1 {name=l3 sig_type=std_logic lab=0}
C {lab_pin.sym} 200 -70 0 1 {name=l4 sig_type=std_logic lab=y0}
C {lab_pin.sym} 200 -50 0 1 {name=l5 sig_type=std_logic lab=y1}
C {lab_pin.sym} 200 -30 0 1 {name=l6 sig_type=std_logic lab=y2}
C {lab_pin.sym} 200 -10 0 1 {name=l7 sig_type=std_logic lab=d0}
C {lab_pin.sym} 200 10 0 1 {name=l8 sig_type=std_logic lab=d1}
C {lab_pin.sym} 200 30 0 1 {name=l9 sig_type=std_logic lab=d2}
C {lab_pin.sym} 200 50 0 1 {name=l10 sig_type=std_logic lab=d3}
C {lab_pin.sym} 200 70 0 1 {name=l11 sig_type=std_logic lab=d4}
C {lab_pin.sym} 200 90 0 1 {name=l12 sig_type=std_logic lab=d5}
C {lab_pin.sym} 200 110 0 1 {name=l13 sig_type=std_logic lab=d6}
C {lab_pin.sym} 200 130 0 1 {name=l14 sig_type=std_logic lab=vrefl}
C {lab_pin.sym} -200 -130 0 0 {name=l15 sig_type=std_logic lab=clk}
C {lab_pin.sym} -200 -110 0 0 {name=l16 sig_type=std_logic lab=vin}
C {vsource.sym} -700 350 0 0 {name=VDD value=3.3 savecurrent=false}
C {lab_pin.sym} -700 290 0 0 {name=l17 sig_type=std_logic lab=vdd}
C {gnd.sym} -700 380 0 0 {name=g0 lab=0}
C {vsource.sym} -570 350 0 0 {name=VCK value="pulse(0 3.3 0 1n 1n 49n 100n)" savecurrent=false}
C {lab_pin.sym} -570 290 0 0 {name=l18 sig_type=std_logic lab=clk}
C {gnd.sym} -570 380 0 0 {name=g1 lab=0}
C {vsource.sym} -440 350 0 0 {name=VIN value="pwl(0 1.0 4u 2.1)" savecurrent=false}
C {lab_pin.sym} -440 290 0 0 {name=l19 sig_type=std_logic lab=vin_gen}
C {gnd.sym} -440 380 0 0 {name=g2 lab=0}
C {vsource.sym} -310 350 0 0 {name=VREFH value=2.0 savecurrent=false}
C {lab_pin.sym} -310 200 0 0 {name=l20 sig_type=std_logic lab=vrefh}
C {gnd.sym} -310 380 0 0 {name=g3 lab=0}
C {vsource.sym} -180 350 0 0 {name=VREFL value=1.1 savecurrent=false}
C {lab_pin.sym} -180 200 0 0 {name=l21 sig_type=std_logic lab=vrefl}
C {gnd.sym} -180 380 0 0 {name=g4 lab=0}
C {code.sym} -700 480 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
.lib $::180MCU_MODELS/sm141064.ngspice res_typical
"}
C {code.sym} -480 480 0 0 {name=NGSPICE only_toplevel=true
value="
.param Lu=19.6u
.control
set wr_singlescale
set wr_vecnames
save i(vdd) i(vrefh) v(vrefh) v(vrefl) v(vin_src) v(x1.clki) v(clk) v(vin) v(x1.t0) v(x1.t1) v(x1.t2) v(x1.t3) v(x1.t4) v(x1.t5) v(x1.t6) v(x1.op0) v(x1.op1) v(x1.op2) v(x1.op3) v(x1.op4) v(x1.op5) v(x1.op6) v(x1.s0) v(x1.s1) v(x1.s2) v(x1.s3) v(x1.s4) v(x1.s5) v(x1.s6) v(x1.on3) v(x1.on1) v(x1.xc1.t) v(x1.xc1.dim) v(x1.xc1.dip) v(x1.r3) v(d0) v(d1) v(d2) v(d3) v(d4) v(d5) v(d6) v(y0) v(y1) v(y2)
tran 20p 4u
meas tran i_vdd avg i(vdd) from=0.5u to=4u
meas tran i_ref avg i(vrefh) from=0.5u to=4u
meas tran tr_clki trig v(x1.clki) val=0.33 rise=10 targ v(x1.clki) val=2.97 rise=10
meas tran tf_clki trig v(x1.clki) val=2.97 fall=10 targ v(x1.clki) val=0.33 fall=10
meas tran td_buf trig v(clk) val=1.65 rise=10 targ v(x1.clki) val=1.65 rise=10
wrdata data/tb_flash_tran.txt v(clk) v(vin) v(x1.t0) v(x1.t1) v(x1.t2) v(x1.t3) v(x1.t4) v(x1.t5) v(x1.t6) v(x1.op3) v(x1.on3) v(x1.s3) v(x1.r3) v(d0) v(d1) v(d2) v(d3) v(d4) v(d5) v(d6) v(y0) v(y1) v(y2)
write tb_flash.raw
.endc
"}
C {launcher.sym} 360 1910 0 0 {name=h5
descr="load waves"
tclcommand="xschem raw_read $netlist_dir/@schname\\\\.raw tran"
}
