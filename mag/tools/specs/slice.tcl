proc B {x1 y1 x2 y2} { box ${x1}um ${y1}um ${x2}um ${y2}um }
load slice
B 8.82 0 8.82 0
getcell comparator child 0 0 parent 8.82um 0
select clear
B 0 20.5 0 20.5
getcell slice_row child 0 0 parent 0 20.5um
select clear
B 0.000 -6.000 22.900 -5.500 ; paint metal1
B 0.000 17.400 22.900 17.900 ; paint metal1
B 0.000 25.600 0.200 26.100 ; paint metal1 ; paint nsubdiff
B -0.300 25.400 0.200 26.300 ; paint nwell
B 0.000 19.300 0.200 19.800 ; paint metal1
B 22.700 25.600 22.900 26.100 ; paint metal1 ; paint nsubdiff
B 22.700 25.400 23.200 26.300 ; paint nwell
B 22.700 19.300 22.900 19.800 ; paint metal1
B 2.310 17.460 2.690 17.840 ; paint metal1 ; paint metal2
B 2.370 17.520 2.630 17.780 ; paint via1
B 2.310 25.660 2.690 26.040 ; paint metal1 ; paint metal2
B 2.370 25.720 2.630 25.980 ; paint via1
B 2.360 17.650 2.640 25.850 ; paint metal2
B 14.630 -5.940 15.010 -5.560 ; paint metal1 ; paint metal2
B 14.690 -5.880 14.950 -5.620 ; paint via1
B 14.630 19.360 15.010 19.740 ; paint metal1 ; paint metal2
B 14.690 19.420 14.950 19.680 ; paint via1
B 14.680 -5.750 14.960 19.550 ; paint metal2
B 5.880 -23.300 6.160 -22.300 ; paint metal3
label vin FreeSans 0.2um 0 0 0 c metal3
port make
B 11.480 -23.300 11.760 -22.300 ; paint metal3
label tap FreeSans 0.2um 0 0 0 c metal3
port make
B 4.380 -23.300 4.660 -22.300 ; paint metal2
label clk FreeSans 0.2um 0 0 0 c metal2
port make
B 21.800 30.600 22.080 31.340 ; paint metal2
label th FreeSans 0.2um 0 0 0 c metal2
port make
B 0.000 17.400 2.000 17.900 ; paint metal1
label vdd FreeSans 0.2um 0 0 0 c metal1
port make
B 0.000 -6.000 2.000 -5.500 ; paint metal1
label vss FreeSans 0.2um 0 0 0 c metal1
port make
select clear
save slice
