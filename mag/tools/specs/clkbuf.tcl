proc B {x1 y1 x2 y2} { box ${x1}um ${y1}um ${x2}um ${y2}um }
proc V1 {x y} { B [expr {$x-0.19}] [expr {$y-0.19}] [expr {$x+0.19}] [expr {$y+0.19}]; paint metal1; paint metal2; B [expr {$x-0.13}] [expr {$y-0.13}] [expr {$x+0.13}] [expr {$y+0.13}]; paint via1 }
proc V2 {x y} { B [expr {$x-0.19}] [expr {$y-0.19}] [expr {$x+0.19}] [expr {$y+0.19}]; paint metal2; paint metal3; B [expr {$x-0.14}] [expr {$y-0.14}] [expr {$x+0.14}] [expr {$y+0.14}]; paint via2 }
load clkbuf
B 1.200 0 1.200 0
getcell inv child 0 0 parent 1.200um 0
select clear
B 3.900 0 3.900 0
getcell inv6 child 0 0 parent 3.900um 0
select clear
B 2.500 5.1 2.900 8.7 ; paint metal1
B 2.500 -1.2 2.900 -0.7 ; paint metal1
V1 0.780 1.700
B 0.640 1.700 0.920 9.600 ; paint metal2
V2 0.780 9.600
B 0.590 9.460 0.970 9.740 ; paint metal3
B 0.590 9.460 0.970 9.740
label in FreeSans 0.2um 0 0 0 c metal3
port make
V1 1.740 3.000
B 1.600 3.000 1.880 10.400 ; paint metal2
V2 1.740 10.400
V1 3.480 4.020
B 3.340 4.020 3.620 10.400 ; paint metal2
V2 3.480 10.400
B 1.550 10.260 3.670 10.540 ; paint metal3
V1 5.240 3.400
B 5.100 3.400 5.380 9.600 ; paint metal2
V2 5.240 9.600
B 5.050 9.460 5.430 9.740 ; paint metal3
B 5.050 9.460 5.430 9.740
label out FreeSans 0.2um 0 0 0 c metal3
port make
B 0.200 5.1 2.500 5.6 ; paint metal1
label vdd FreeSans 0.2um 0 0 0 c metal1
port make
B 0.200 -1.2 2.500 -0.7 ; paint metal1
label vss FreeSans 0.2um 0 0 0 c metal1
port make
select clear
save clkbuf
