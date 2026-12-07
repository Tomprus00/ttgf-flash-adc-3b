proc B {x1 y1 x2 y2} { box ${x1}um ${y1}um ${x2}um ${y2}um }
proc V1 {x y} { B [expr {$x-0.19}] [expr {$y-0.19}] [expr {$x+0.19}] [expr {$y+0.19}]; paint metal1; paint metal2; B [expr {$x-0.13}] [expr {$y-0.13}] [expr {$x+0.13}] [expr {$y+0.13}]; paint via1 }
proc V2 {x y} { B [expr {$x-0.19}] [expr {$y-0.19}] [expr {$x+0.19}] [expr {$y+0.19}]; paint metal2; paint metal3; B [expr {$x-0.14}] [expr {$y-0.14}] [expr {$x+0.14}] [expr {$y+0.14}]; paint via2 }
load slice_row
B 1.200 0 1.200 0
getcell buffer child 0 0 parent 1.200um 0
select clear
B 6.500 0 6.500 0
getcell buffer child 0 0 parent 6.500um 0
select clear
B 11.800 0 11.800 0
getcell nand2 child 0 0 parent 11.800um 0
select clear
B 15.300 0 15.300 0
getcell nand2 child 0 0 parent 15.300um 0
select clear
B 18.800 0 18.800 0
getcell buffer child 0 0 parent 18.800um 0
select clear
B 5.100 5.1 5.500 5.6 ; paint metal1
B 4.850 4.900 5.750 5.800 ; paint nwell
B 5.100 5.1 5.500 5.6 ; paint nsubdiff
B 5.100 -1.2 5.500 -0.7 ; paint metal1
B 10.400 5.1 10.800 6.8 ; paint metal1
B 10.150 4.900 11.050 7.000 ; paint nwell
B 10.400 5.1 10.800 6.8 ; paint nsubdiff
B 10.400 -1.2 10.800 -0.7 ; paint metal1
B 13.900 6.3 14.300 6.8 ; paint metal1
B 13.650 6.100 14.550 7.000 ; paint nwell
B 13.900 6.3 14.300 6.8 ; paint nsubdiff
B 13.900 -1.2 14.300 -0.7 ; paint metal1
B 17.400 5.1 17.800 6.8 ; paint metal1
B 17.150 4.900 18.050 7.000 ; paint nwell
B 17.400 5.1 17.800 6.8 ; paint nsubdiff
B 17.400 -1.2 17.800 -0.7 ; paint metal1
V1 0.780 1.700
B 0.640 1.700 0.920 7.700 ; paint metal2
V2 0.780 7.700
B 6.860 -2.740 7.140 7.840 ; paint metal2
V2 7.000 7.700
B 0.590 7.560 7.190 7.840 ; paint metal3
B 0.590 7.560 7.190 7.840
label op FreeSans 0.2um 0 0 0 c metal3
port make
V1 4.340 3.000
B 4.200 3.000 4.480 8.500 ; paint metal2
V2 4.340 8.500
V1 13.300 3.100
B 13.160 3.100 13.440 8.500 ; paint metal2
V2 13.300 8.500
B 4.150 8.360 13.490 8.640 ; paint metal3
V1 6.080 1.700
B 5.940 1.700 6.220 9.300 ; paint metal2
V2 6.080 9.300
B 10.500 -2.740 10.780 9.440 ; paint metal2
V2 10.640 9.300
B 5.890 9.160 10.830 9.440 ; paint metal3
B 5.890 9.160 10.830 9.440
label on FreeSans 0.2um 0 0 0 c metal3
port make
V1 9.640 3.000
B 9.500 3.000 9.780 7.700 ; paint metal2
V2 9.640 7.700
V1 14.880 3.100
B 14.740 3.100 15.020 7.700 ; paint metal2
V2 14.880 7.700
B 9.450 7.560 15.070 7.840 ; paint metal3
V1 11.380 3.100
B 11.240 3.100 11.520 10.100 ; paint metal2
V2 11.380 10.100
V1 15.840 4.200
B 15.700 4.200 15.980 10.100 ; paint metal2
V2 15.840 10.100
B 11.190 9.960 16.030 10.240 ; paint metal3
V1 12.340 4.200
B 12.200 4.200 12.480 9.300 ; paint metal2
V2 12.340 9.300
V1 16.800 3.100
B 16.660 3.100 16.940 9.300 ; paint metal2
V2 16.800 9.300
V1 18.380 1.700
B 18.240 1.700 18.520 9.300 ; paint metal2
V2 18.380 9.300
B 12.150 9.160 18.570 9.440 ; paint metal3
V1 21.940 3.000
B 21.800 3.000 22.080 7.700 ; paint metal2
V2 21.940 7.700
B 21.800 7.560 22.080 10.840 ; paint metal2
V2 21.940 7.700
B 21.750 7.560 22.130 7.840 ; paint metal3
B 21.750 7.560 22.130 7.840
label th FreeSans 0.2um 0 0 0 c metal3
port make
B 0.200 5.1 5.100 5.6 ; paint metal1
label vdd FreeSans 0.2um 0 0 0 c metal1
port make
B 0.200 -1.2 5.100 -0.7 ; paint metal1
label vss FreeSans 0.2um 0 0 0 c metal1
port make
select clear
save slice_row
