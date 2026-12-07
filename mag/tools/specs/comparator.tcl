proc B {x1 y1 x2 y2} { box ${x1}um ${y1}um ${x2}um ${y2}um }
load comparator
B -1.200 0.000 1.200 2.000 ; paint ndiff
B -1.135 0.065 -0.905 1.935 ; paint ndc
B -1.135 0.005 -0.905 1.995 ; paint metal1
B -0.115 0.065 0.115 1.935 ; paint ndc
B -0.115 0.005 0.115 1.995 ; paint metal1
B 0.905 0.065 1.135 1.935 ; paint ndc
B 0.905 0.005 1.135 1.995 ; paint metal1
B -1.200 3.000 1.200 5.000 ; paint ndiff
B -1.135 3.065 -0.905 4.935 ; paint ndc
B -1.135 3.005 -0.905 4.995 ; paint metal1
B -0.115 3.065 0.115 4.935 ; paint ndc
B -0.115 3.005 0.115 4.995 ; paint metal1
B 0.905 3.065 1.135 4.935 ; paint ndc
B 0.905 3.005 1.135 4.995 ; paint metal1
B -0.760 2.700 -0.260 5.520 ; paint poly
B -0.625 5.200 -0.395 5.430 ; paint pc
B -0.625 5.000 -0.395 5.630 ; paint metal1
B 0.260 2.700 0.760 5.520 ; paint poly
B 0.395 5.200 0.625 5.430 ; paint pc
B 0.395 5.000 0.625 5.630 ; paint metal1
B -0.760 -0.520 -0.260 2.300 ; paint poly
B -0.625 -0.430 -0.395 -0.200 ; paint pc
B -0.625 -0.630 -0.395 0.000 ; paint metal1
B 0.260 -0.520 0.760 2.300 ; paint poly
B 0.395 -0.430 0.625 -0.200 ; paint pc
B 0.395 -0.630 0.625 0.000 ; paint metal1
B -0.115 -2.205 0.115 4.995 ; paint metal1
B -1.135 3.005 -0.905 10.195 ; paint metal1
B 0.905 3.005 1.135 10.195 ; paint metal1
B -1.210 0.810 -0.830 1.190 ; paint metal1 ; paint metal2
B -1.150 0.870 -0.890 1.130 ; paint via1
B -2.140 0.860 -0.880 1.140 ; paint metal2
B -2.140 0.860 -1.860 6.140 ; paint metal2
B -2.140 5.860 1.240 6.140 ; paint metal2
B 0.910 5.810 1.290 6.190 ; paint metal1 ; paint metal2
B 0.970 5.870 1.230 6.130 ; paint via1
B 0.830 0.810 1.210 1.190 ; paint metal1 ; paint metal2
B 0.890 0.870 1.150 1.130 ; paint via1
B 0.880 0.860 2.140 1.140 ; paint metal2
B 1.860 0.860 2.140 6.940 ; paint metal2
B -1.240 6.660 2.140 6.940 ; paint metal2
B -1.290 6.610 -0.910 6.990 ; paint metal1 ; paint metal2
B -1.230 6.670 -0.970 6.930 ; paint via1
B -0.625 5.145 -0.395 7.600 ; paint metal1
B -0.590 7.410 -0.210 7.790 ; paint metal1 ; paint metal2
B -0.530 7.470 -0.270 7.730 ; paint via1
B -0.590 7.410 -0.210 7.790 ; paint metal2 ; paint metal3
B -0.540 7.460 -0.260 7.740 ; paint via2
B -2.940 7.460 -0.260 7.740 ; paint metal3
B -2.940 -1.040 -2.660 7.740 ; paint metal3
B 0.395 5.145 0.625 7.600 ; paint metal1
B 0.210 7.410 0.590 7.790 ; paint metal1 ; paint metal2
B 0.270 7.470 0.530 7.730 ; paint via1
B 0.210 7.410 0.590 7.790 ; paint metal2 ; paint metal3
B 0.260 7.460 0.540 7.740 ; paint via2
B 0.260 7.460 2.940 7.740 ; paint metal3
B 2.660 -1.840 2.940 7.740 ; paint metal3
B 0.395 -0.900 0.625 -0.145 ; paint metal1
B 0.395 -1.040 1.300 -0.760 ; paint metal1
B 1.110 -1.090 1.490 -0.710 ; paint metal1 ; paint metal2
B 1.170 -1.030 1.430 -0.770 ; paint via1
B 1.110 -1.090 1.490 -0.710 ; paint metal2 ; paint metal3
B 1.160 -1.040 1.440 -0.760 ; paint via2
B -2.940 -1.040 1.440 -0.760 ; paint metal3
B -0.625 -1.700 -0.395 -0.145 ; paint metal1
B -1.300 -1.840 -0.395 -1.560 ; paint metal1
B -1.490 -1.890 -1.110 -1.510 ; paint metal1 ; paint metal2
B -1.430 -1.830 -1.170 -1.570 ; paint via1
B -1.490 -1.890 -1.110 -1.510 ; paint metal2 ; paint metal3
B -1.440 -1.840 -1.160 -1.560 ; paint via2
B -1.440 -1.840 2.940 -1.560 ; paint metal3
B -0.980 -4.200 0.980 -2.200 ; paint ndiff
B -0.915 -4.135 -0.685 -2.265 ; paint ndc
B -0.915 -4.195 -0.685 -2.205 ; paint metal1
B -0.115 -4.135 0.115 -2.265 ; paint ndc
B -0.115 -4.195 0.115 -2.205 ; paint metal1
B 0.685 -4.135 0.915 -2.265 ; paint ndc
B 0.685 -4.195 0.915 -2.205 ; paint metal1
B -0.540 -4.860 -0.260 -1.900 ; paint poly
B 0.260 -4.860 0.540 -1.900 ; paint poly
B -1.600 -4.860 0.540 -4.500 ; paint poly
B -1.535 -4.795 -1.305 -4.565 ; paint pc
B -1.610 -4.870 -1.230 -4.490 ; paint metal1
B -4.440 -4.820 -1.280 -4.540 ; paint metal1
B -4.490 -4.870 -4.110 -4.490 ; paint metal1 ; paint metal2
B -4.430 -4.810 -4.170 -4.550 ; paint via1
B -4.440 -23.440 -4.160 16.920 ; paint metal2
B -0.915 -5.500 -0.685 -4.195 ; paint metal1
B 0.685 -5.500 0.915 -4.195 ; paint metal1
B -8.500 -6.000 8.500 -5.500 ; paint psubdiff
B -8.435 -5.935 8.435 -5.565 ; paint psc
B -9.000 -6.000 9.440 -5.500 ; paint metal1
B -2.000 8.200 -0.840 10.200 ; paint ndiff
B -1.935 8.265 -1.705 10.135 ; paint ndc
B -1.935 8.205 -1.705 10.195 ; paint metal1
B -1.135 8.265 -0.905 10.135 ; paint ndc
B -1.135 8.205 -0.905 10.195 ; paint metal1
B 0.840 8.200 2.000 10.200 ; paint ndiff
B 0.905 8.265 1.135 10.135 ; paint ndc
B 0.905 8.205 1.135 10.195 ; paint metal1
B 1.705 8.265 1.935 10.135 ; paint ndc
B 1.705 8.205 1.935 10.195 ; paint metal1
B -2.800 12.400 -0.840 14.400 ; paint pdiff
B -2.735 12.465 -2.505 14.335 ; paint pdc
B -2.735 12.405 -2.505 14.395 ; paint metal1
B -1.935 12.465 -1.705 14.335 ; paint pdc
B -1.935 12.405 -1.705 14.395 ; paint metal1
B -1.135 12.465 -0.905 14.335 ; paint pdc
B -1.135 12.405 -0.905 14.395 ; paint metal1
B 0.840 12.400 2.800 14.400 ; paint pdiff
B 0.905 12.465 1.135 14.335 ; paint pdc
B 0.905 12.405 1.135 14.395 ; paint metal1
B 1.705 12.465 1.935 14.335 ; paint pdc
B 1.705 12.405 1.935 14.395 ; paint metal1
B 2.505 12.465 2.735 14.335 ; paint pdc
B 2.505 12.405 2.735 14.395 ; paint metal1
B -1.560 7.900 -1.280 14.700 ; paint poly
B -2.360 10.500 -2.080 14.700 ; paint poly
B -2.360 10.500 -0.440 10.860 ; paint poly
B -0.735 10.565 -0.505 10.795 ; paint pc
B -0.810 10.490 -0.430 10.870 ; paint metal1
B 1.280 7.900 1.560 14.700 ; paint poly
B 2.080 11.300 2.360 14.700 ; paint poly
B 0.440 11.300 2.360 11.660 ; paint poly
B 0.505 11.365 0.735 11.595 ; paint pc
B 0.430 11.290 0.810 11.670 ; paint metal1
B -1.935 8.205 -1.705 16.295 ; paint metal1
B 1.705 8.205 1.935 16.295 ; paint metal1
B -0.810 10.490 -0.430 10.870 ; paint metal1 ; paint metal2
B -0.750 10.550 -0.490 10.810 ; paint via1
B -0.760 10.540 1.960 10.820 ; paint metal2
B 1.630 10.490 2.010 10.870 ; paint metal1 ; paint metal2
B 1.690 10.550 1.950 10.810 ; paint via1
B -1.960 11.340 0.760 11.620 ; paint metal1
B -2.010 13.210 -1.630 13.590 ; paint metal1 ; paint metal2
B -1.950 13.270 -1.690 13.530 ; paint via1
B -1.960 13.260 -1.680 18.240 ; paint metal2
B 1.630 13.210 2.010 13.590 ; paint metal1 ; paint metal2
B 1.690 13.270 1.950 13.530 ; paint via1
B 1.680 13.260 1.960 18.240 ; paint metal2
B -2.735 12.405 -2.505 17.400 ; paint metal1
B -1.135 12.405 -0.905 17.400 ; paint metal1
B 0.905 12.405 1.135 17.400 ; paint metal1
B 2.505 12.405 2.735 17.400 ; paint metal1
B -4.100 11.000 4.100 18.100 ; paint nwell
B -3.600 15.300 -1.640 16.300 ; paint pdiff
B -3.535 15.365 -3.305 16.235 ; paint pdc
B -3.535 15.305 -3.305 16.295 ; paint metal1
B -2.735 15.365 -2.505 16.235 ; paint pdc
B -2.735 15.305 -2.505 16.295 ; paint metal1
B -1.935 15.365 -1.705 16.235 ; paint pdc
B -1.935 15.305 -1.705 16.295 ; paint metal1
B 1.640 15.300 3.600 16.300 ; paint pdiff
B 1.705 15.365 1.935 16.235 ; paint pdc
B 1.705 15.305 1.935 16.295 ; paint metal1
B 2.505 15.365 2.735 16.235 ; paint pdc
B 2.505 15.305 2.735 16.295 ; paint metal1
B 3.305 15.365 3.535 16.235 ; paint pdc
B 3.305 15.305 3.535 16.295 ; paint metal1
B -3.160 15.000 -2.880 16.600 ; paint poly
B -2.360 15.000 -2.080 16.600 ; paint poly
B 2.080 15.000 2.360 16.600 ; paint poly
B 2.880 15.000 3.160 16.600 ; paint poly
B -3.160 16.600 3.160 16.960 ; paint poly
B -0.115 16.665 0.115 16.895 ; paint pc
B -0.190 16.590 0.190 16.970 ; paint metal1
B -0.190 16.590 0.190 16.970 ; paint metal1 ; paint metal2
B -0.130 16.650 0.130 16.910 ; paint via1
B -0.190 16.590 0.190 16.970 ; paint metal2 ; paint metal3
B -0.140 16.640 0.140 16.920 ; paint via2
B -4.490 16.590 -4.110 16.970 ; paint metal2 ; paint metal3
B -4.440 16.640 -4.160 16.920 ; paint via2
B -4.440 16.640 0.140 16.920 ; paint metal3
B -1.210 9.010 -0.830 9.390 ; paint metal1 ; paint metal2
B -1.150 9.070 -0.890 9.330 ; paint via1
B -3.560 9.060 -0.880 9.340 ; paint metal2
B -3.560 9.060 -3.280 15.940 ; paint metal2
B -3.610 15.610 -3.230 15.990 ; paint metal1 ; paint metal2
B -3.550 15.670 -3.290 15.930 ; paint via1
B 0.830 9.010 1.210 9.390 ; paint metal1 ; paint metal2
B 0.890 9.070 1.150 9.330 ; paint via1
B 0.880 9.060 3.560 9.340 ; paint metal2
B 3.280 9.060 3.560 15.940 ; paint metal2
B 3.230 15.610 3.610 15.990 ; paint metal1 ; paint metal2
B 3.290 15.670 3.550 15.930 ; paint via1
B -3.900 17.400 3.900 17.900 ; paint nsubdiff
B -3.835 17.465 3.835 17.835 ; paint nsc
B -3.900 17.400 3.900 17.900 ; paint metal1
B -9.000 -23.000 9.440 -7.000 ; paint ndiff
B -8.935 -22.935 -8.705 -7.065 ; paint ndc
B -8.935 -22.995 -8.705 -7.005 ; paint metal1
B -4.415 -22.935 -4.185 -7.065 ; paint ndc
B -4.415 -22.995 -4.185 -7.005 ; paint metal1
B 0.105 -22.935 0.335 -7.065 ; paint ndc
B 0.105 -22.995 0.335 -7.005 ; paint metal1
B 4.625 -22.935 4.855 -7.065 ; paint ndc
B 4.625 -22.995 4.855 -7.005 ; paint metal1
B 9.145 -22.935 9.375 -7.065 ; paint ndc
B 9.145 -22.995 9.375 -7.005 ; paint metal1
B -8.935 -22.995 -8.705 -5.500 ; paint metal1
B -4.415 -22.995 -4.185 -5.500 ; paint metal1
B 0.105 -22.995 0.335 -5.500 ; paint metal1
B 4.625 -22.995 4.855 -5.500 ; paint metal1
B 9.145 -22.995 9.375 -5.500 ; paint metal1
B -8.560 -23.300 -4.560 -6.400 ; paint poly
B -4.040 -23.300 -0.040 -6.400 ; paint poly
B 0.480 -23.300 4.480 -6.400 ; paint poly
B 5.000 -23.300 9.000 -6.400 ; paint poly
B -8.560 -6.780 9.000 -6.400 ; paint poly
B 2.685 -6.705 2.915 -6.475 ; paint pc
B 2.610 -6.780 2.990 -6.400 ; paint metal1
B 2.610 -6.780 2.990 -6.400 ; paint metal1 ; paint metal2
B 2.670 -6.720 2.930 -6.460 ; paint via1
B 2.610 -6.780 2.990 -6.400 ; paint metal2 ; paint metal3
B 2.660 -6.730 2.940 -6.450 ; paint via2
B 2.660 -23.440 2.940 -1.560 ; paint metal3
B -2.940 -23.440 -2.660 -0.760 ; paint metal3
B -2.940 -23.300 -2.660 -22.300
label inp FreeSans 0.2um 0 0 0 c metal3
port make
B 2.660 -23.300 2.940 -22.300
label inn FreeSans 0.2um 0 0 0 c metal3
port make
B -1.960 17.400 -1.680 18.100
label outp FreeSans 0.2um 0 0 0 c metal2
port make
B 1.680 17.400 1.960 18.100
label outn FreeSans 0.2um 0 0 0 c metal2
port make
B -4.440 -23.300 -4.160 -22.300
label clk FreeSans 0.2um 0 0 0 c metal2
port make
B -3.900 17.400 3.900 17.900
label vdd FreeSans 0.2um 0 0 0 c metal1
port make
B -8.500 -6.000 8.500 -5.500
label vss FreeSans 0.2um 0 0 0 c metal1
port make
select clear
save comparator
