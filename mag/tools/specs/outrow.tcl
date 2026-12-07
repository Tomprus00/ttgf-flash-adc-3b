proc B {x1 y1 x2 y2} { box ${x1}um ${y1}um ${x2}um ${y2}um }
proc V1 {x y} { B [expr {$x-0.19}] [expr {$y-0.19}] [expr {$x+0.19}] [expr {$y+0.19}]; paint metal1; paint metal2; B [expr {$x-0.13}] [expr {$y-0.13}] [expr {$x+0.13}] [expr {$y+0.13}]; paint via1 }
proc V2 {x y} { B [expr {$x-0.19}] [expr {$y-0.19}] [expr {$x+0.19}] [expr {$y+0.19}]; paint metal2; paint metal3; B [expr {$x-0.14}] [expr {$y-0.14}] [expr {$x+0.14}] [expr {$y+0.14}]; paint via2 }
load outrow
B 1.200 0 1.200 0
getcell inv child 0 0 parent 1.200um 0
select clear
B 3.900 0 3.900 0
getcell inv6 child 0 0 parent 3.900um 0
select clear
B 8.900 0 8.900 0
getcell inv child 0 0 parent 8.900um 0
select clear
B 11.600 0 11.600 0
getcell nand2 child 0 0 parent 11.600um 0
select clear
B 15.100 0 15.100 0
getcell inv child 0 0 parent 15.100um 0
select clear
B 17.800 0 17.800 0
getcell nand2 child 0 0 parent 17.800um 0
select clear
B 21.300 0 21.300 0
getcell nand2 child 0 0 parent 21.300um 0
select clear
B 24.800 0 24.800 0
getcell nand2 child 0 0 parent 24.800um 0
select clear
B 28.300 0 28.300 0
getcell inv child 0 0 parent 28.300um 0
select clear
B 31.000 0 31.000 0
getcell inv child 0 0 parent 31.000um 0
select clear
B 33.700 0 33.700 0
getcell nand2 child 0 0 parent 33.700um 0
select clear
B 37.200 0 37.200 0
getcell nand2 child 0 0 parent 37.200um 0
select clear
B 40.700 0 40.700 0
getcell inv child 0 0 parent 40.700um 0
select clear
B 43.400 0 43.400 0
getcell nand2 child 0 0 parent 43.400um 0
select clear
B 46.900 0 46.900 0
getcell inv child 0 0 parent 46.900um 0
select clear
B 49.600 0 49.600 0
getcell nand2 child 0 0 parent 49.600um 0
select clear
B 53.100 0 53.100 0
getcell buffer child 0 0 parent 53.100um 0
select clear
B 58.400 0 58.400 0
getcell buffer child 0 0 parent 58.400um 0
select clear
B 63.700 0 63.700 0
getcell buffer child 0 0 parent 63.700um 0
select clear
B 69.000 0 69.000 0
getcell buffer child 0 0 parent 69.000um 0
select clear
B 74.300 0 74.300 0
getcell buffer child 0 0 parent 74.300um 0
select clear
B 79.600 0 79.600 0
getcell buffer child 0 0 parent 79.600um 0
select clear
B 84.900 0 84.900 0
getcell buffer child 0 0 parent 84.900um 0
select clear
B 90.200 0 90.200 0
getcell buffer child 0 0 parent 90.200um 0
select clear
B 95.500 0 95.500 0
getcell buffer child 0 0 parent 95.500um 0
select clear
B 100.800 0 100.800 0
getcell buffer child 0 0 parent 100.800um 0
select clear
B 106.100 0 106.100 0
getcell buffer child 0 0 parent 106.100um 0
select clear
B 2.500 5.1 2.900 8.7 ; paint metal1
B 2.250 4.900 3.150 8.900 ; paint nwell
B 2.500 5.1 2.900 8.7 ; paint nsubdiff
B 2.500 -1.2 2.900 -0.7 ; paint metal1
B 7.500 5.1 7.900 8.7 ; paint metal1
B 7.250 4.900 8.150 8.900 ; paint nwell
B 7.500 5.1 7.900 8.7 ; paint nsubdiff
B 7.500 -1.2 7.900 -0.7 ; paint metal1
B 10.200 5.1 10.600 6.8 ; paint metal1
B 9.950 4.900 10.850 7.000 ; paint nwell
B 10.200 5.1 10.600 6.8 ; paint nsubdiff
B 10.200 -1.2 10.600 -0.7 ; paint metal1
B 13.700 5.1 14.100 6.8 ; paint metal1
B 13.450 4.900 14.350 7.000 ; paint nwell
B 13.700 5.1 14.100 6.8 ; paint nsubdiff
B 13.700 -1.2 14.100 -0.7 ; paint metal1
B 16.400 5.1 16.800 6.8 ; paint metal1
B 16.150 4.900 17.050 7.000 ; paint nwell
B 16.400 5.1 16.800 6.8 ; paint nsubdiff
B 16.400 -1.2 16.800 -0.7 ; paint metal1
B 19.900 6.3 20.300 6.8 ; paint metal1
B 19.650 6.100 20.550 7.000 ; paint nwell
B 19.900 6.3 20.300 6.8 ; paint nsubdiff
B 19.900 -1.2 20.300 -0.7 ; paint metal1
B 23.400 6.3 23.800 6.8 ; paint metal1
B 23.150 6.100 24.050 7.000 ; paint nwell
B 23.400 6.3 23.800 6.8 ; paint nsubdiff
B 23.400 -1.2 23.800 -0.7 ; paint metal1
B 26.900 5.1 27.300 6.8 ; paint metal1
B 26.650 4.900 27.550 7.000 ; paint nwell
B 26.900 5.1 27.300 6.8 ; paint nsubdiff
B 26.900 -1.2 27.300 -0.7 ; paint metal1
B 29.600 5.1 30.000 5.6 ; paint metal1
B 29.350 4.900 30.250 5.800 ; paint nwell
B 29.600 5.1 30.000 5.6 ; paint nsubdiff
B 29.600 -1.2 30.000 -0.7 ; paint metal1
B 32.300 5.1 32.700 6.8 ; paint metal1
B 32.050 4.900 32.950 7.000 ; paint nwell
B 32.300 5.1 32.700 6.8 ; paint nsubdiff
B 32.300 -1.2 32.700 -0.7 ; paint metal1
B 35.800 6.3 36.200 6.8 ; paint metal1
B 35.550 6.100 36.450 7.000 ; paint nwell
B 35.800 6.3 36.200 6.8 ; paint nsubdiff
B 35.800 -1.2 36.200 -0.7 ; paint metal1
B 39.300 5.1 39.700 6.8 ; paint metal1
B 39.050 4.900 39.950 7.000 ; paint nwell
B 39.300 5.1 39.700 6.8 ; paint nsubdiff
B 39.300 -1.2 39.700 -0.7 ; paint metal1
B 42.000 5.1 42.400 6.8 ; paint metal1
B 41.750 4.900 42.650 7.000 ; paint nwell
B 42.000 5.1 42.400 6.8 ; paint nsubdiff
B 42.000 -1.2 42.400 -0.7 ; paint metal1
B 45.500 5.1 45.900 6.8 ; paint metal1
B 45.250 4.900 46.150 7.000 ; paint nwell
B 45.500 5.1 45.900 6.8 ; paint nsubdiff
B 45.500 -1.2 45.900 -0.7 ; paint metal1
B 48.200 5.1 48.600 6.8 ; paint metal1
B 47.950 4.900 48.850 7.000 ; paint nwell
B 48.200 5.1 48.600 6.8 ; paint nsubdiff
B 48.200 -1.2 48.600 -0.7 ; paint metal1
B 51.700 5.1 52.100 6.8 ; paint metal1
B 51.450 4.900 52.350 7.000 ; paint nwell
B 51.700 5.1 52.100 6.8 ; paint nsubdiff
B 51.700 -1.2 52.100 -0.7 ; paint metal1
B 57.000 5.1 57.400 5.6 ; paint metal1
B 56.750 4.900 57.650 5.800 ; paint nwell
B 57.000 5.1 57.400 5.6 ; paint nsubdiff
B 57.000 -1.2 57.400 -0.7 ; paint metal1
B 62.300 5.1 62.700 5.6 ; paint metal1
B 62.050 4.900 62.950 5.800 ; paint nwell
B 62.300 5.1 62.700 5.6 ; paint nsubdiff
B 62.300 -1.2 62.700 -0.7 ; paint metal1
B 67.600 5.1 68.000 5.6 ; paint metal1
B 67.350 4.900 68.250 5.800 ; paint nwell
B 67.600 5.1 68.000 5.6 ; paint nsubdiff
B 67.600 -1.2 68.000 -0.7 ; paint metal1
B 72.900 5.1 73.300 5.6 ; paint metal1
B 72.650 4.900 73.550 5.800 ; paint nwell
B 72.900 5.1 73.300 5.6 ; paint nsubdiff
B 72.900 -1.2 73.300 -0.7 ; paint metal1
B 78.200 5.1 78.600 5.6 ; paint metal1
B 77.950 4.900 78.850 5.800 ; paint nwell
B 78.200 5.1 78.600 5.6 ; paint nsubdiff
B 78.200 -1.2 78.600 -0.7 ; paint metal1
B 83.500 5.1 83.900 5.6 ; paint metal1
B 83.250 4.900 84.150 5.800 ; paint nwell
B 83.500 5.1 83.900 5.6 ; paint nsubdiff
B 83.500 -1.2 83.900 -0.7 ; paint metal1
B 88.800 5.1 89.200 5.6 ; paint metal1
B 88.550 4.900 89.450 5.800 ; paint nwell
B 88.800 5.1 89.200 5.6 ; paint nsubdiff
B 88.800 -1.2 89.200 -0.7 ; paint metal1
B 94.100 5.1 94.500 5.6 ; paint metal1
B 93.850 4.900 94.750 5.800 ; paint nwell
B 94.100 5.1 94.500 5.6 ; paint nsubdiff
B 94.100 -1.2 94.500 -0.7 ; paint metal1
B 99.400 5.1 99.800 5.6 ; paint metal1
B 99.150 4.900 100.050 5.800 ; paint nwell
B 99.400 5.1 99.800 5.6 ; paint nsubdiff
B 99.400 -1.2 99.800 -0.7 ; paint metal1
B 104.700 5.1 105.100 5.6 ; paint metal1
B 104.450 4.900 105.350 5.800 ; paint nwell
B 104.700 5.1 105.100 5.6 ; paint nsubdiff
B 104.700 -1.2 105.100 -0.7 ; paint metal1
V1 5.240 3.400
B 5.100 3.400 5.380 9.600 ; paint metal2
V2 5.240 9.600
B -2.140 -62.920 -1.860 9.740 ; paint metal2
V2 -2.000 9.600
B -2.190 9.460 5.430 9.740 ; paint metal3
V1 0.780 1.700
B 0.640 1.700 0.920 10.400 ; paint metal2
V2 0.780 10.400
B 0.590 10.260 0.970 10.540 ; paint metal3
B 0.590 10.260 0.970 10.540
label clk FreeSans 0.2um 0 0 0 c metal3
port make
V1 1.740 3.000
B 1.600 3.000 1.880 11.200 ; paint metal2
V2 1.740 11.200
V1 3.480 4.020
B 3.340 4.020 3.620 11.200 ; paint metal2
V2 3.480 11.200
B 1.550 11.060 3.670 11.340 ; paint metal3
V1 8.480 1.700
B 8.340 1.700 8.620 9.600 ; paint metal2
V2 8.480 9.600
V1 22.800 3.100
B 22.660 3.100 22.940 9.600 ; paint metal2
V2 22.800 9.600
V1 63.280 1.700
B 63.140 1.700 63.420 9.600 ; paint metal2
V2 63.280 9.600
B 7.440 -6.180 7.720 9.740 ; paint metal2
V2 7.580 9.600
B 7.390 9.460 63.470 9.740 ; paint metal3
V1 9.440 3.000
B 9.300 3.000 9.580 10.400 ; paint metal2
V2 9.440 10.400
V1 11.180 3.100
B 11.040 3.100 11.320 10.400 ; paint metal2
V2 11.180 10.400
B 9.250 10.260 11.370 10.540 ; paint metal3
V1 12.140 4.200
B 12.000 4.200 12.280 11.200 ; paint metal2
V2 12.140 11.200
V1 26.300 3.100
B 26.160 3.100 26.440 11.200 ; paint metal2
V2 26.300 11.200
B 11.950 11.060 26.490 11.340 ; paint metal3
V1 13.100 3.100
B 12.960 3.100 13.240 10.400 ; paint metal2
V2 13.100 10.400
V1 57.980 1.700
B 57.840 1.700 58.120 10.400 ; paint metal2
V2 57.980 10.400
B 13.660 -5.380 13.940 10.540 ; paint metal2
V2 13.800 10.400
B 12.910 10.260 58.170 10.540 ; paint metal3
V1 14.680 1.700
B 14.540 1.700 14.820 12.000 ; paint metal2
V2 14.680 12.000
V1 52.680 1.700
B 52.540 1.700 52.820 12.000 ; paint metal2
V2 52.680 12.000
V1 73.880 1.700
B 73.740 1.700 74.020 12.000 ; paint metal2
V2 73.880 12.000
B 16.240 -4.580 16.520 12.140 ; paint metal2
V2 16.380 12.000
B 14.490 11.860 74.070 12.140 ; paint metal3
V1 15.640 3.000
B 15.500 3.000 15.780 12.800 ; paint metal2
V2 15.640 12.800
V1 17.380 3.100
B 17.240 3.100 17.520 12.800 ; paint metal2
V2 17.380 12.800
V1 20.880 3.100
B 20.740 3.100 21.020 12.800 ; paint metal2
V2 20.880 12.800
B 15.450 12.660 21.070 12.940 ; paint metal3
V1 18.340 4.200
B 18.200 4.200 18.480 13.600 ; paint metal2
V2 18.340 13.600
V1 24.380 3.100
B 24.240 3.100 24.520 13.600 ; paint metal2
V2 24.380 13.600
B 18.150 13.460 24.570 13.740 ; paint metal3
V1 19.300 3.100
B 19.160 3.100 19.440 14.400 ; paint metal2
V2 19.300 14.400
V1 68.580 1.700
B 68.440 1.700 68.720 14.400 ; paint metal2
V2 68.580 14.400
B 19.860 -3.780 20.140 14.540 ; paint metal2
V2 20.000 14.400
B 19.110 14.260 68.770 14.540 ; paint metal3
V1 21.840 4.200
B 21.700 4.200 21.980 15.200 ; paint metal2
V2 21.840 15.200
V1 35.200 3.100
B 35.060 3.100 35.340 15.200 ; paint metal2
V2 35.200 15.200
B 21.650 15.060 35.390 15.340 ; paint metal3
V1 25.340 4.200
B 25.200 4.200 25.480 12.800 ; paint metal2
V2 25.340 12.800
V1 27.880 1.700
B 27.740 1.700 28.020 12.800 ; paint metal2
V2 27.880 12.800
B 25.150 12.660 28.070 12.940 ; paint metal3
V1 28.840 3.000
B 28.700 3.000 28.980 11.200 ; paint metal2
V2 28.840 11.200
V1 51.100 3.100
B 50.960 3.100 51.240 11.200 ; paint metal2
V2 51.100 11.200
B 28.650 11.060 51.290 11.340 ; paint metal3
V1 30.580 1.700
B 30.440 1.700 30.720 12.800 ; paint metal2
V2 30.580 12.800
V1 84.480 1.700
B 84.340 1.700 84.620 12.800 ; paint metal2
V2 84.480 12.800
B 29.540 -5.380 29.820 12.940 ; paint metal2
V2 29.680 12.800
B 29.490 12.660 84.670 12.940 ; paint metal3
V1 31.540 3.000
B 31.400 3.000 31.680 13.600 ; paint metal2
V2 31.540 13.600
V1 33.280 3.100
B 33.140 3.100 33.420 13.600 ; paint metal2
V2 33.280 13.600
V1 36.780 3.100
B 36.640 3.100 36.920 13.600 ; paint metal2
V2 36.780 13.600
B 31.350 13.460 36.970 13.740 ; paint metal3
V1 34.240 4.200
B 34.100 4.200 34.380 16.000 ; paint metal2
V2 34.240 16.000
V1 100.380 1.700
B 100.240 1.700 100.520 16.000 ; paint metal2
V2 100.380 16.000
B 34.050 15.860 100.570 16.140 ; paint metal3
V1 37.740 4.200
B 37.600 4.200 37.880 15.200 ; paint metal2
V2 37.740 15.200
V1 44.900 3.100
B 44.760 3.100 45.040 15.200 ; paint metal2
V2 44.900 15.200
B 37.550 15.060 45.090 15.340 ; paint metal3
V1 38.700 3.100
B 38.560 3.100 38.840 13.600 ; paint metal2
V2 38.700 13.600
V1 79.180 1.700
B 79.040 1.700 79.320 13.600 ; paint metal2
V2 79.180 13.600
B 39.310 -2.980 39.590 13.740 ; paint metal2
V2 39.450 13.600
B 38.510 13.460 79.370 13.740 ; paint metal3
V1 40.280 1.700
B 40.140 1.700 40.420 16.800 ; paint metal2
V2 40.280 16.800
V1 89.780 1.700
B 89.640 1.700 89.920 16.800 ; paint metal2
V2 89.780 16.800
B 41.840 -2.180 42.120 16.940 ; paint metal2
V2 41.980 16.800
B 40.090 16.660 89.970 16.940 ; paint metal3
V1 41.240 3.000
B 41.100 3.000 41.380 17.600 ; paint metal2
V2 41.240 17.600
V1 42.980 3.100
B 42.840 3.100 43.120 17.600 ; paint metal2
V2 42.980 17.600
B 41.050 17.460 43.170 17.740 ; paint metal3
V1 43.940 4.200
B 43.800 4.200 44.080 18.400 ; paint metal2
V2 43.940 18.400
V1 46.480 1.700
B 46.340 1.700 46.620 18.400 ; paint metal2
V2 46.480 18.400
B 43.750 18.260 46.670 18.540 ; paint metal3
V1 47.440 3.000
B 47.300 3.000 47.580 15.200 ; paint metal2
V2 47.440 15.200
V1 49.180 3.100
B 49.040 3.100 49.320 15.200 ; paint metal2
V2 49.180 15.200
B 47.250 15.060 49.370 15.340 ; paint metal3
V1 50.140 4.200
B 50.000 4.200 50.280 17.600 ; paint metal2
V2 50.140 17.600
V1 95.080 1.700
B 94.940 1.700 95.220 17.600 ; paint metal2
V2 95.080 17.600
B 49.950 17.460 95.270 17.740 ; paint metal3
V1 56.240 3.000
B 56.100 3.000 56.380 11.200 ; paint metal2
V2 56.240 11.200
V1 105.680 1.700
B 105.540 1.700 105.820 11.200 ; paint metal2
V2 105.680 11.200
B 56.050 11.060 105.870 11.340 ; paint metal3
V1 61.540 3.000
B 61.400 3.000 61.680 10.400 ; paint metal2
V2 61.540 10.400
B 61.350 10.260 61.730 10.540 ; paint metal3
B 61.350 10.260 61.730 10.540
label d0 FreeSans 0.2um 0 0 0 c metal3
port make
V1 66.840 3.000
B 66.700 3.000 66.980 9.600 ; paint metal2
V2 66.840 9.600
B 66.650 9.460 67.030 9.740 ; paint metal3
B 66.650 9.460 67.030 9.740
label d1 FreeSans 0.2um 0 0 0 c metal3
port make
V1 72.140 3.000
B 72.000 3.000 72.280 9.600 ; paint metal2
V2 72.140 9.600
B 71.950 9.460 72.330 9.740 ; paint metal3
B 71.950 9.460 72.330 9.740
label d2 FreeSans 0.2um 0 0 0 c metal3
port make
V1 77.440 3.000
B 77.300 3.000 77.580 9.600 ; paint metal2
V2 77.440 9.600
B 77.250 9.460 77.630 9.740 ; paint metal3
B 77.250 9.460 77.630 9.740
label d3 FreeSans 0.2um 0 0 0 c metal3
port make
V1 82.740 3.000
B 82.600 3.000 82.880 9.600 ; paint metal2
V2 82.740 9.600
B 82.550 9.460 82.930 9.740 ; paint metal3
B 82.550 9.460 82.930 9.740
label d4 FreeSans 0.2um 0 0 0 c metal3
port make
V1 88.040 3.000
B 87.900 3.000 88.180 9.600 ; paint metal2
V2 88.040 9.600
B 87.850 9.460 88.230 9.740 ; paint metal3
B 87.850 9.460 88.230 9.740
label d5 FreeSans 0.2um 0 0 0 c metal3
port make
V1 93.340 3.000
B 93.200 3.000 93.480 9.600 ; paint metal2
V2 93.340 9.600
B 93.150 9.460 93.530 9.740 ; paint metal3
B 93.150 9.460 93.530 9.740
label d6 FreeSans 0.2um 0 0 0 c metal3
port make
V1 98.640 3.000
B 98.500 3.000 98.780 9.600 ; paint metal2
V2 98.640 9.600
B 98.450 9.460 98.830 9.740 ; paint metal3
B 98.450 9.460 98.830 9.740
label y0 FreeSans 0.2um 0 0 0 c metal3
port make
V1 103.940 3.000
B 103.800 3.000 104.080 9.600 ; paint metal2
V2 103.940 9.600
B 103.750 9.460 104.130 9.740 ; paint metal3
B 103.750 9.460 104.130 9.740
label y1 FreeSans 0.2um 0 0 0 c metal3
port make
V1 109.240 3.000
B 109.100 3.000 109.380 9.600 ; paint metal2
V2 109.240 9.600
B 109.050 9.460 109.430 9.740 ; paint metal3
B 109.050 9.460 109.430 9.740
label y2 FreeSans 0.2um 0 0 0 c metal3
port make
B 0.200 5.1 2.500 5.6 ; paint metal1
label vdd FreeSans 0.2um 0 0 0 c metal1
port make
B 0.200 -1.2 2.500 -0.7 ; paint metal1
label vss FreeSans 0.2um 0 0 0 c metal1
port make
select clear
save outrow
