proc B {x1 y1 x2 y2} { box ${x1}um ${y1}um ${x2}um ${y2}um }
proc V1 {x y} { B [expr {$x-0.19}] [expr {$y-0.19}] [expr {$x+0.19}] [expr {$y+0.19}]; paint metal1; paint metal2; B [expr {$x-0.13}] [expr {$y-0.13}] [expr {$x+0.13}] [expr {$y+0.13}]; paint via1 }
proc V2 {x y} { B [expr {$x-0.19}] [expr {$y-0.19}] [expr {$x+0.19}] [expr {$y+0.19}]; paint metal2; paint metal3; B [expr {$x-0.14}] [expr {$y-0.14}] [expr {$x+0.14}] [expr {$y+0.14}]; paint via2 }
load sr_latch
B 1.200 0 1.200 0
getcell nand2 child 0 0 parent 1.200um 0
select clear
B 4.700 0 4.700 0
getcell nand2 child 0 0 parent 4.700um 0
select clear
B 8.200 0 8.200 0
getcell buffer child 0 0 parent 8.200um 0
select clear
B 3.300 6.3 3.700 6.8 ; paint metal1
B 3.300 -1.2 3.700 -0.7 ; paint metal1
B 6.800 5.1 7.200 6.8 ; paint metal1
B 6.800 -1.2 7.200 -0.7 ; paint metal1
V1 0.780 3.100
B 0.640 3.100 0.920 7.700 ; paint metal2
V2 0.780 7.700
V1 5.240 4.200
B 5.100 4.200 5.380 7.700 ; paint metal2
V2 5.240 7.700
B 0.590 7.560 5.430 7.840 ; paint metal3
B 0.590 7.560 5.430 7.840
label qb FreeSans 0.2um 0 0 0 c metal3
port make
V1 1.740 4.200
B 1.600 4.200 1.880 8.500 ; paint metal2
V2 1.740 8.500
V1 6.200 3.100
B 6.060 3.100 6.340 8.500 ; paint metal2
V2 6.200 8.500
V1 7.780 1.700
B 7.640 1.700 7.920 8.500 ; paint metal2
V2 7.780 8.500
B 1.550 8.360 7.970 8.640 ; paint metal3
V1 2.700 3.100
B 2.560 3.100 2.840 9.300 ; paint metal2
V2 2.700 9.300
B 2.510 9.160 2.890 9.440 ; paint metal3
B 2.510 9.160 2.890 9.440
label s FreeSans 0.2um 0 0 0 c metal3
port make
V1 4.280 3.100
B 4.140 3.100 4.420 9.300 ; paint metal2
V2 4.280 9.300
B 4.090 9.160 4.470 9.440 ; paint metal3
B 4.090 9.160 4.470 9.440
label r FreeSans 0.2um 0 0 0 c metal3
port make
V1 11.340 3.000
B 11.200 3.000 11.480 7.700 ; paint metal2
V2 11.340 7.700
B 11.150 7.560 11.530 7.840 ; paint metal3
B 11.150 7.560 11.530 7.840
label q FreeSans 0.2um 0 0 0 c metal3
port make
B 0.200 6.3 3.300 6.8 ; paint metal1
label vdd FreeSans 0.2um 0 0 0 c metal1
port make
B 0.200 -1.2 3.300 -0.7 ; paint metal1
label vss FreeSans 0.2um 0 0 0 c metal1
port make
select clear
save sr_latch
