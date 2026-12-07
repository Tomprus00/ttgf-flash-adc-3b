proc B {x1 y1 x2 y2} { box ${x1}um ${y1}um ${x2}um ${y2}um }
proc V1 {x y} { B [expr {$x-0.19}] [expr {$y-0.19}] [expr {$x+0.19}] [expr {$y+0.19}]; paint metal1; paint metal2; B [expr {$x-0.13}] [expr {$y-0.13}] [expr {$x+0.13}] [expr {$y+0.13}]; paint via1 }
proc V2 {x y} { B [expr {$x-0.19}] [expr {$y-0.19}] [expr {$x+0.19}] [expr {$y+0.19}]; paint metal2; paint metal3; B [expr {$x-0.14}] [expr {$y-0.14}] [expr {$x+0.14}] [expr {$y+0.14}]; paint via2 }
load encoder
B 1.200 0 1.200 0
getcell inv child 0 0 parent 1.200um 0
select clear
B 3.900 0 3.900 0
getcell nand2 child 0 0 parent 3.900um 0
select clear
B 7.400 0 7.400 0
getcell inv child 0 0 parent 7.400um 0
select clear
B 10.100 0 10.100 0
getcell nand2 child 0 0 parent 10.100um 0
select clear
B 13.600 0 13.600 0
getcell nand2 child 0 0 parent 13.600um 0
select clear
B 17.100 0 17.100 0
getcell nand2 child 0 0 parent 17.100um 0
select clear
B 20.600 0 20.600 0
getcell inv child 0 0 parent 20.600um 0
select clear
B 23.300 0 23.300 0
getcell inv child 0 0 parent 23.300um 0
select clear
B 26.000 0 26.000 0
getcell nand2 child 0 0 parent 26.000um 0
select clear
B 29.500 0 29.500 0
getcell nand2 child 0 0 parent 29.500um 0
select clear
B 33.000 0 33.000 0
getcell inv child 0 0 parent 33.000um 0
select clear
B 35.700 0 35.700 0
getcell nand2 child 0 0 parent 35.700um 0
select clear
B 39.200 0 39.200 0
getcell inv child 0 0 parent 39.200um 0
select clear
B 41.900 0 41.900 0
getcell nand2 child 0 0 parent 41.900um 0
select clear
B 45.400 0 45.400 0
getcell buffer child 0 0 parent 45.400um 0
select clear
B 2.500 5.1 2.900 6.8 ; paint metal1
B 2.500 -1.2 2.900 -0.7 ; paint metal1
B 6.000 5.1 6.400 6.8 ; paint metal1
B 6.000 -1.2 6.400 -0.7 ; paint metal1
B 8.700 5.1 9.100 6.8 ; paint metal1
B 8.700 -1.2 9.100 -0.7 ; paint metal1
B 12.200 6.3 12.600 6.8 ; paint metal1
B 12.200 -1.2 12.600 -0.7 ; paint metal1
B 15.700 6.3 16.100 6.8 ; paint metal1
B 15.700 -1.2 16.100 -0.7 ; paint metal1
B 19.200 5.1 19.600 6.8 ; paint metal1
B 19.200 -1.2 19.600 -0.7 ; paint metal1
B 21.900 5.1 22.300 5.6 ; paint metal1
B 21.900 -1.2 22.300 -0.7 ; paint metal1
B 24.600 5.1 25.000 6.8 ; paint metal1
B 24.600 -1.2 25.000 -0.7 ; paint metal1
B 28.100 6.3 28.500 6.8 ; paint metal1
B 28.100 -1.2 28.500 -0.7 ; paint metal1
B 31.600 5.1 32.000 6.8 ; paint metal1
B 31.600 -1.2 32.000 -0.7 ; paint metal1
B 34.300 5.1 34.700 6.8 ; paint metal1
B 34.300 -1.2 34.700 -0.7 ; paint metal1
B 37.800 5.1 38.200 6.8 ; paint metal1
B 37.800 -1.2 38.200 -0.7 ; paint metal1
B 40.500 5.1 40.900 6.8 ; paint metal1
B 40.500 -1.2 40.900 -0.7 ; paint metal1
B 44.000 5.1 44.400 6.8 ; paint metal1
B 44.000 -1.2 44.400 -0.7 ; paint metal1
V1 0.780 1.700
B 0.640 1.700 0.920 7.700 ; paint metal2
V2 0.780 7.700
V1 15.100 3.100
B 14.960 3.100 15.240 7.700 ; paint metal2
V2 15.100 7.700
B 0.590 7.560 15.290 7.840 ; paint metal3
B 0.590 7.560 15.290 7.840
label d1 FreeSans 0.2um 0 0 0 c metal3
port make
V1 1.740 3.000
B 1.600 3.000 1.880 8.500 ; paint metal2
V2 1.740 8.500
V1 3.480 3.100
B 3.340 3.100 3.620 8.500 ; paint metal2
V2 3.480 8.500
B 1.550 8.360 3.670 8.640 ; paint metal3
V1 4.440 4.200
B 4.300 4.200 4.580 9.300 ; paint metal2
V2 4.440 9.300
V1 18.600 3.100
B 18.460 3.100 18.740 9.300 ; paint metal2
V2 18.600 9.300
B 4.250 9.160 18.790 9.440 ; paint metal3
V1 5.400 3.100
B 5.260 3.100 5.540 8.500 ; paint metal2
V2 5.400 8.500
B 5.210 8.360 5.590 8.640 ; paint metal3
B 5.210 8.360 5.590 8.640
label d0 FreeSans 0.2um 0 0 0 c metal3
port make
V1 6.980 1.700
B 6.840 1.700 7.120 8.500 ; paint metal2
V2 6.980 8.500
V1 44.980 1.700
B 44.840 1.700 45.120 8.500 ; paint metal2
V2 44.980 8.500
B 6.790 8.360 45.170 8.640 ; paint metal3
B 6.790 8.360 45.170 8.640
label d3 FreeSans 0.2um 0 0 0 c metal3
port make
V1 7.940 3.000
B 7.800 3.000 8.080 10.100 ; paint metal2
V2 7.940 10.100
V1 9.680 3.100
B 9.540 3.100 9.820 10.100 ; paint metal2
V2 9.680 10.100
V1 13.180 3.100
B 13.040 3.100 13.320 10.100 ; paint metal2
V2 13.180 10.100
B 7.750 9.960 13.370 10.240 ; paint metal3
V1 10.640 4.200
B 10.500 4.200 10.780 10.900 ; paint metal2
V2 10.640 10.900
V1 16.680 3.100
B 16.540 3.100 16.820 10.900 ; paint metal2
V2 16.680 10.900
B 10.450 10.760 16.870 11.040 ; paint metal3
V1 11.600 3.100
B 11.460 3.100 11.740 11.700 ; paint metal2
V2 11.600 11.700
B 11.410 11.560 11.790 11.840 ; paint metal3
B 11.410 11.560 11.790 11.840
label d2 FreeSans 0.2um 0 0 0 c metal3
port make
V1 14.140 4.200
B 14.000 4.200 14.280 11.700 ; paint metal2
V2 14.140 11.700
V1 27.500 3.100
B 27.360 3.100 27.640 11.700 ; paint metal2
V2 27.500 11.700
B 13.950 11.560 27.690 11.840 ; paint metal3
V1 17.640 4.200
B 17.500 4.200 17.780 7.700 ; paint metal2
V2 17.640 7.700
V1 20.180 1.700
B 20.040 1.700 20.320 7.700 ; paint metal2
V2 20.180 7.700
B 17.450 7.560 20.370 7.840 ; paint metal3
V1 21.140 3.000
B 21.000 3.000 21.280 9.300 ; paint metal2
V2 21.140 9.300
V1 43.400 3.100
B 43.260 3.100 43.540 9.300 ; paint metal2
V2 43.400 9.300
B 20.950 9.160 43.590 9.440 ; paint metal3
V1 22.880 1.700
B 22.740 1.700 23.020 7.700 ; paint metal2
V2 22.880 7.700
B 22.690 7.560 23.070 7.840 ; paint metal3
B 22.690 7.560 23.070 7.840
label d5 FreeSans 0.2um 0 0 0 c metal3
port make
V1 23.840 3.000
B 23.700 3.000 23.980 10.100 ; paint metal2
V2 23.840 10.100
V1 25.580 3.100
B 25.440 3.100 25.720 10.100 ; paint metal2
V2 25.580 10.100
V1 29.080 3.100
B 28.940 3.100 29.220 10.100 ; paint metal2
V2 29.080 10.100
B 23.650 9.960 29.270 10.240 ; paint metal3
V1 26.540 4.200
B 26.400 4.200 26.680 7.700 ; paint metal2
V2 26.540 7.700
B 26.350 7.560 26.730 7.840 ; paint metal3
B 26.350 7.560 26.730 7.840
label y1 FreeSans 0.2um 0 0 0 c metal3
port make
V1 30.040 4.200
B 29.900 4.200 30.180 7.700 ; paint metal2
V2 30.040 7.700
V1 37.200 3.100
B 37.060 3.100 37.340 7.700 ; paint metal2
V2 37.200 7.700
B 29.850 7.560 37.390 7.840 ; paint metal3
V1 31.000 3.100
B 30.860 3.100 31.140 10.100 ; paint metal2
V2 31.000 10.100
B 30.810 9.960 31.190 10.240 ; paint metal3
B 30.810 9.960 31.190 10.240
label d4 FreeSans 0.2um 0 0 0 c metal3
port make
V1 32.580 1.700
B 32.440 1.700 32.720 10.100 ; paint metal2
V2 32.580 10.100
B 32.390 9.960 32.770 10.240 ; paint metal3
B 32.390 9.960 32.770 10.240
label d6 FreeSans 0.2um 0 0 0 c metal3
port make
V1 33.540 3.000
B 33.400 3.000 33.680 10.900 ; paint metal2
V2 33.540 10.900
V1 35.280 3.100
B 35.140 3.100 35.420 10.900 ; paint metal2
V2 35.280 10.900
B 33.350 10.760 35.470 11.040 ; paint metal3
V1 36.240 4.200
B 36.100 4.200 36.380 10.100 ; paint metal2
V2 36.240 10.100
V1 38.780 1.700
B 38.640 1.700 38.920 10.100 ; paint metal2
V2 38.780 10.100
B 36.050 9.960 38.970 10.240 ; paint metal3
V1 39.740 3.000
B 39.600 3.000 39.880 7.700 ; paint metal2
V2 39.740 7.700
V1 41.480 3.100
B 41.340 3.100 41.620 7.700 ; paint metal2
V2 41.480 7.700
B 39.550 7.560 41.670 7.840 ; paint metal3
V1 42.440 4.200
B 42.300 4.200 42.580 10.100 ; paint metal2
V2 42.440 10.100
B 42.250 9.960 42.630 10.240 ; paint metal3
B 42.250 9.960 42.630 10.240
label y0 FreeSans 0.2um 0 0 0 c metal3
port make
V1 48.540 3.000
B 48.400 3.000 48.680 7.700 ; paint metal2
V2 48.540 7.700
B 48.350 7.560 48.730 7.840 ; paint metal3
B 48.350 7.560 48.730 7.840
label y2 FreeSans 0.2um 0 0 0 c metal3
port make
B 0.200 5.1 2.500 5.6 ; paint metal1
label vdd FreeSans 0.2um 0 0 0 c metal1
port make
B 0.200 -1.2 2.500 -0.7 ; paint metal1
label vss FreeSans 0.2um 0 0 0 c metal1
port make
select clear
save encoder
