proc B {x1 y1 x2 y2} { box ${x1}um ${y1}um ${x2}um ${y2}um }
load tt_um_tomprus00_flash_adc_3b
addpath $::env(PDK_ROOT)/$::env(PDK)/libs.ref/gf180mcu_fd_sc_mcu7t5v0/mag
B 0.5 4.5 6.5 321
erase metal4
erase labels
B 150.8 105.37 150.8 105.37
getcell flash_core child 0 0 parent 150.8um 105.37um
select clear
B 144.600 5.000 146.600 320.360 ; paint metal4
B 145.410 39.180 145.790 39.560 ; paint metal1 ; paint metal2
B 145.470 39.240 145.730 39.500 ; paint via1
B 145.410 39.180 145.790 39.560 ; paint metal2 ; paint metal3
B 145.460 39.230 145.740 39.510 ; paint via2
B 145.410 39.180 145.790 39.560 ; paint metal3 ; paint metal4
B 145.460 39.230 145.740 39.510 ; paint via3
B 145.410 42.180 145.790 42.560 ; paint metal1 ; paint metal2
B 145.470 42.240 145.730 42.500 ; paint via1
B 145.410 42.180 145.790 42.560 ; paint metal2 ; paint metal3
B 145.460 42.230 145.740 42.510 ; paint via2
B 145.410 42.180 145.790 42.560 ; paint metal3 ; paint metal4
B 145.460 42.230 145.740 42.510 ; paint via3
B 145.410 45.180 145.790 45.560 ; paint metal1 ; paint metal2
B 145.470 45.240 145.730 45.500 ; paint via1
B 145.410 45.180 145.790 45.560 ; paint metal2 ; paint metal3
B 145.460 45.230 145.740 45.510 ; paint via2
B 145.410 45.180 145.790 45.560 ; paint metal3 ; paint metal4
B 145.460 45.230 145.740 45.510 ; paint via3
B 145.410 48.180 145.790 48.560 ; paint metal1 ; paint metal2
B 145.470 48.240 145.730 48.500 ; paint via1
B 145.410 48.180 145.790 48.560 ; paint metal2 ; paint metal3
B 145.460 48.230 145.740 48.510 ; paint via2
B 145.410 48.180 145.790 48.560 ; paint metal3 ; paint metal4
B 145.460 48.230 145.740 48.510 ; paint via3
B 145.410 51.180 145.790 51.560 ; paint metal1 ; paint metal2
B 145.470 51.240 145.730 51.500 ; paint via1
B 145.410 51.180 145.790 51.560 ; paint metal2 ; paint metal3
B 145.460 51.230 145.740 51.510 ; paint via2
B 145.410 51.180 145.790 51.560 ; paint metal3 ; paint metal4
B 145.460 51.230 145.740 51.510 ; paint via3
B 145.410 54.180 145.790 54.560 ; paint metal1 ; paint metal2
B 145.470 54.240 145.730 54.500 ; paint via1
B 145.410 54.180 145.790 54.560 ; paint metal2 ; paint metal3
B 145.460 54.230 145.740 54.510 ; paint via2
B 145.410 54.180 145.790 54.560 ; paint metal3 ; paint metal4
B 145.460 54.230 145.740 54.510 ; paint via3
B 145.410 57.180 145.790 57.560 ; paint metal1 ; paint metal2
B 145.470 57.240 145.730 57.500 ; paint via1
B 145.410 57.180 145.790 57.560 ; paint metal2 ; paint metal3
B 145.460 57.230 145.740 57.510 ; paint via2
B 145.410 57.180 145.790 57.560 ; paint metal3 ; paint metal4
B 145.460 57.230 145.740 57.510 ; paint via3
B 145.410 60.180 145.790 60.560 ; paint metal1 ; paint metal2
B 145.470 60.240 145.730 60.500 ; paint via1
B 145.410 60.180 145.790 60.560 ; paint metal2 ; paint metal3
B 145.460 60.230 145.740 60.510 ; paint via2
B 145.410 60.180 145.790 60.560 ; paint metal3 ; paint metal4
B 145.460 60.230 145.740 60.510 ; paint via3
B 145.410 63.180 145.790 63.560 ; paint metal1 ; paint metal2
B 145.470 63.240 145.730 63.500 ; paint via1
B 145.410 63.180 145.790 63.560 ; paint metal2 ; paint metal3
B 145.460 63.230 145.740 63.510 ; paint via2
B 145.410 63.180 145.790 63.560 ; paint metal3 ; paint metal4
B 145.460 63.230 145.740 63.510 ; paint via3
B 145.410 66.180 145.790 66.560 ; paint metal1 ; paint metal2
B 145.470 66.240 145.730 66.500 ; paint via1
B 145.410 66.180 145.790 66.560 ; paint metal2 ; paint metal3
B 145.460 66.230 145.740 66.510 ; paint via2
B 145.410 66.180 145.790 66.560 ; paint metal3 ; paint metal4
B 145.460 66.230 145.740 66.510 ; paint via3
B 145.410 69.180 145.790 69.560 ; paint metal1 ; paint metal2
B 145.470 69.240 145.730 69.500 ; paint via1
B 145.410 69.180 145.790 69.560 ; paint metal2 ; paint metal3
B 145.460 69.230 145.740 69.510 ; paint via2
B 145.410 69.180 145.790 69.560 ; paint metal3 ; paint metal4
B 145.460 69.230 145.740 69.510 ; paint via3
B 145.410 72.180 145.790 72.560 ; paint metal1 ; paint metal2
B 145.470 72.240 145.730 72.500 ; paint via1
B 145.410 72.180 145.790 72.560 ; paint metal2 ; paint metal3
B 145.460 72.230 145.740 72.510 ; paint via2
B 145.410 72.180 145.790 72.560 ; paint metal3 ; paint metal4
B 145.460 72.230 145.740 72.510 ; paint via3
B 145.410 75.180 145.790 75.560 ; paint metal1 ; paint metal2
B 145.470 75.240 145.730 75.500 ; paint via1
B 145.410 75.180 145.790 75.560 ; paint metal2 ; paint metal3
B 145.460 75.230 145.740 75.510 ; paint via2
B 145.410 75.180 145.790 75.560 ; paint metal3 ; paint metal4
B 145.460 75.230 145.740 75.510 ; paint via3
B 145.410 78.180 145.790 78.560 ; paint metal1 ; paint metal2
B 145.470 78.240 145.730 78.500 ; paint via1
B 145.410 78.180 145.790 78.560 ; paint metal2 ; paint metal3
B 145.460 78.230 145.740 78.510 ; paint via2
B 145.410 78.180 145.790 78.560 ; paint metal3 ; paint metal4
B 145.460 78.230 145.740 78.510 ; paint via3
B 145.410 81.180 145.790 81.560 ; paint metal1 ; paint metal2
B 145.470 81.240 145.730 81.500 ; paint via1
B 145.410 81.180 145.790 81.560 ; paint metal2 ; paint metal3
B 145.460 81.230 145.740 81.510 ; paint via2
B 145.410 81.180 145.790 81.560 ; paint metal3 ; paint metal4
B 145.460 81.230 145.740 81.510 ; paint via3
B 145.410 84.180 145.790 84.560 ; paint metal1 ; paint metal2
B 145.470 84.240 145.730 84.500 ; paint via1
B 145.410 84.180 145.790 84.560 ; paint metal2 ; paint metal3
B 145.460 84.230 145.740 84.510 ; paint via2
B 145.410 84.180 145.790 84.560 ; paint metal3 ; paint metal4
B 145.460 84.230 145.740 84.510 ; paint via3
B 145.410 87.180 145.790 87.560 ; paint metal1 ; paint metal2
B 145.470 87.240 145.730 87.500 ; paint via1
B 145.410 87.180 145.790 87.560 ; paint metal2 ; paint metal3
B 145.460 87.230 145.740 87.510 ; paint via2
B 145.410 87.180 145.790 87.560 ; paint metal3 ; paint metal4
B 145.460 87.230 145.740 87.510 ; paint via3
B 145.410 90.180 145.790 90.560 ; paint metal1 ; paint metal2
B 145.470 90.240 145.730 90.500 ; paint via1
B 145.410 90.180 145.790 90.560 ; paint metal2 ; paint metal3
B 145.460 90.230 145.740 90.510 ; paint via2
B 145.410 90.180 145.790 90.560 ; paint metal3 ; paint metal4
B 145.460 90.230 145.740 90.510 ; paint via3
B 145.410 93.180 145.790 93.560 ; paint metal1 ; paint metal2
B 145.470 93.240 145.730 93.500 ; paint via1
B 145.410 93.180 145.790 93.560 ; paint metal2 ; paint metal3
B 145.460 93.230 145.740 93.510 ; paint via2
B 145.410 93.180 145.790 93.560 ; paint metal3 ; paint metal4
B 145.460 93.230 145.740 93.510 ; paint via3
B 145.410 96.180 145.790 96.560 ; paint metal1 ; paint metal2
B 145.470 96.240 145.730 96.500 ; paint via1
B 145.410 96.180 145.790 96.560 ; paint metal2 ; paint metal3
B 145.460 96.230 145.740 96.510 ; paint via2
B 145.410 96.180 145.790 96.560 ; paint metal3 ; paint metal4
B 145.460 96.230 145.740 96.510 ; paint via3
B 145.410 99.180 145.790 99.560 ; paint metal1 ; paint metal2
B 145.470 99.240 145.730 99.500 ; paint via1
B 145.410 99.180 145.790 99.560 ; paint metal2 ; paint metal3
B 145.460 99.230 145.740 99.510 ; paint via2
B 145.410 99.180 145.790 99.560 ; paint metal3 ; paint metal4
B 145.460 99.230 145.740 99.510 ; paint via3
B 145.410 102.180 145.790 102.560 ; paint metal1 ; paint metal2
B 145.470 102.240 145.730 102.500 ; paint via1
B 145.410 102.180 145.790 102.560 ; paint metal2 ; paint metal3
B 145.460 102.230 145.740 102.510 ; paint via2
B 145.410 102.180 145.790 102.560 ; paint metal3 ; paint metal4
B 145.460 102.230 145.740 102.510 ; paint via3
B 145.410 105.180 145.790 105.560 ; paint metal1 ; paint metal2
B 145.470 105.240 145.730 105.500 ; paint via1
B 145.410 105.180 145.790 105.560 ; paint metal2 ; paint metal3
B 145.460 105.230 145.740 105.510 ; paint via2
B 145.410 105.180 145.790 105.560 ; paint metal3 ; paint metal4
B 145.460 105.230 145.740 105.510 ; paint via3
B 145.410 108.180 145.790 108.560 ; paint metal1 ; paint metal2
B 145.470 108.240 145.730 108.500 ; paint via1
B 145.410 108.180 145.790 108.560 ; paint metal2 ; paint metal3
B 145.460 108.230 145.740 108.510 ; paint via2
B 145.410 108.180 145.790 108.560 ; paint metal3 ; paint metal4
B 145.460 108.230 145.740 108.510 ; paint via3
B 145.410 111.180 145.790 111.560 ; paint metal1 ; paint metal2
B 145.470 111.240 145.730 111.500 ; paint via1
B 145.410 111.180 145.790 111.560 ; paint metal2 ; paint metal3
B 145.460 111.230 145.740 111.510 ; paint via2
B 145.410 111.180 145.790 111.560 ; paint metal3 ; paint metal4
B 145.460 111.230 145.740 111.510 ; paint via3
B 145.410 114.180 145.790 114.560 ; paint metal1 ; paint metal2
B 145.470 114.240 145.730 114.500 ; paint via1
B 145.410 114.180 145.790 114.560 ; paint metal2 ; paint metal3
B 145.460 114.230 145.740 114.510 ; paint via2
B 145.410 114.180 145.790 114.560 ; paint metal3 ; paint metal4
B 145.460 114.230 145.740 114.510 ; paint via3
B 145.410 117.180 145.790 117.560 ; paint metal1 ; paint metal2
B 145.470 117.240 145.730 117.500 ; paint via1
B 145.410 117.180 145.790 117.560 ; paint metal2 ; paint metal3
B 145.460 117.230 145.740 117.510 ; paint via2
B 145.410 117.180 145.790 117.560 ; paint metal3 ; paint metal4
B 145.460 117.230 145.740 117.510 ; paint via3
B 145.410 120.180 145.790 120.560 ; paint metal1 ; paint metal2
B 145.470 120.240 145.730 120.500 ; paint via1
B 145.410 120.180 145.790 120.560 ; paint metal2 ; paint metal3
B 145.460 120.230 145.740 120.510 ; paint via2
B 145.410 120.180 145.790 120.560 ; paint metal3 ; paint metal4
B 145.460 120.230 145.740 120.510 ; paint via3
B 145.410 123.180 145.790 123.560 ; paint metal1 ; paint metal2
B 145.470 123.240 145.730 123.500 ; paint via1
B 145.410 123.180 145.790 123.560 ; paint metal2 ; paint metal3
B 145.460 123.230 145.740 123.510 ; paint via2
B 145.410 123.180 145.790 123.560 ; paint metal3 ; paint metal4
B 145.460 123.230 145.740 123.510 ; paint via3
B 145.410 126.180 145.790 126.560 ; paint metal1 ; paint metal2
B 145.470 126.240 145.730 126.500 ; paint via1
B 145.410 126.180 145.790 126.560 ; paint metal2 ; paint metal3
B 145.460 126.230 145.740 126.510 ; paint via2
B 145.410 126.180 145.790 126.560 ; paint metal3 ; paint metal4
B 145.460 126.230 145.740 126.510 ; paint via3
B 145.410 129.180 145.790 129.560 ; paint metal1 ; paint metal2
B 145.470 129.240 145.730 129.500 ; paint via1
B 145.410 129.180 145.790 129.560 ; paint metal2 ; paint metal3
B 145.460 129.230 145.740 129.510 ; paint via2
B 145.410 129.180 145.790 129.560 ; paint metal3 ; paint metal4
B 145.460 129.230 145.740 129.510 ; paint via3
B 145.410 132.180 145.790 132.560 ; paint metal1 ; paint metal2
B 145.470 132.240 145.730 132.500 ; paint via1
B 145.410 132.180 145.790 132.560 ; paint metal2 ; paint metal3
B 145.460 132.230 145.740 132.510 ; paint via2
B 145.410 132.180 145.790 132.560 ; paint metal3 ; paint metal4
B 145.460 132.230 145.740 132.510 ; paint via3
B 145.410 135.180 145.790 135.560 ; paint metal1 ; paint metal2
B 145.470 135.240 145.730 135.500 ; paint via1
B 145.410 135.180 145.790 135.560 ; paint metal2 ; paint metal3
B 145.460 135.230 145.740 135.510 ; paint via2
B 145.410 135.180 145.790 135.560 ; paint metal3 ; paint metal4
B 145.460 135.230 145.740 135.510 ; paint via3
B 145.410 138.180 145.790 138.560 ; paint metal1 ; paint metal2
B 145.470 138.240 145.730 138.500 ; paint via1
B 145.410 138.180 145.790 138.560 ; paint metal2 ; paint metal3
B 145.460 138.230 145.740 138.510 ; paint via2
B 145.410 138.180 145.790 138.560 ; paint metal3 ; paint metal4
B 145.460 138.230 145.740 138.510 ; paint via3
B 145.410 141.180 145.790 141.560 ; paint metal1 ; paint metal2
B 145.470 141.240 145.730 141.500 ; paint via1
B 145.410 141.180 145.790 141.560 ; paint metal2 ; paint metal3
B 145.460 141.230 145.740 141.510 ; paint via2
B 145.410 141.180 145.790 141.560 ; paint metal3 ; paint metal4
B 145.460 141.230 145.740 141.510 ; paint via3
B 144.600 5.000 146.600 320.360
label VGND FreeSans 2um 90 0 0 c metal4
port make 52
port use ground
port class bidirectional
B 314.800 5.000 316.800 320.360 ; paint metal4
B 315.610 26.180 315.990 26.560 ; paint metal1 ; paint metal2
B 315.670 26.240 315.930 26.500 ; paint via1
B 315.610 26.180 315.990 26.560 ; paint metal2 ; paint metal3
B 315.660 26.230 315.940 26.510 ; paint via2
B 315.610 26.180 315.990 26.560 ; paint metal3 ; paint metal4
B 315.660 26.230 315.940 26.510 ; paint via3
B 315.610 29.180 315.990 29.560 ; paint metal1 ; paint metal2
B 315.670 29.240 315.930 29.500 ; paint via1
B 315.610 29.180 315.990 29.560 ; paint metal2 ; paint metal3
B 315.660 29.230 315.940 29.510 ; paint via2
B 315.610 29.180 315.990 29.560 ; paint metal3 ; paint metal4
B 315.660 29.230 315.940 29.510 ; paint via3
B 315.610 32.180 315.990 32.560 ; paint metal1 ; paint metal2
B 315.670 32.240 315.930 32.500 ; paint via1
B 315.610 32.180 315.990 32.560 ; paint metal2 ; paint metal3
B 315.660 32.230 315.940 32.510 ; paint via2
B 315.610 32.180 315.990 32.560 ; paint metal3 ; paint metal4
B 315.660 32.230 315.940 32.510 ; paint via3
B 315.610 35.180 315.990 35.560 ; paint metal1 ; paint metal2
B 315.670 35.240 315.930 35.500 ; paint via1
B 315.610 35.180 315.990 35.560 ; paint metal2 ; paint metal3
B 315.660 35.230 315.940 35.510 ; paint via2
B 315.610 35.180 315.990 35.560 ; paint metal3 ; paint metal4
B 315.660 35.230 315.940 35.510 ; paint via3
B 315.610 38.180 315.990 38.560 ; paint metal1 ; paint metal2
B 315.670 38.240 315.930 38.500 ; paint via1
B 315.610 38.180 315.990 38.560 ; paint metal2 ; paint metal3
B 315.660 38.230 315.940 38.510 ; paint via2
B 315.610 38.180 315.990 38.560 ; paint metal3 ; paint metal4
B 315.660 38.230 315.940 38.510 ; paint via3
B 315.610 41.180 315.990 41.560 ; paint metal1 ; paint metal2
B 315.670 41.240 315.930 41.500 ; paint via1
B 315.610 41.180 315.990 41.560 ; paint metal2 ; paint metal3
B 315.660 41.230 315.940 41.510 ; paint via2
B 315.610 41.180 315.990 41.560 ; paint metal3 ; paint metal4
B 315.660 41.230 315.940 41.510 ; paint via3
B 315.610 44.180 315.990 44.560 ; paint metal1 ; paint metal2
B 315.670 44.240 315.930 44.500 ; paint via1
B 315.610 44.180 315.990 44.560 ; paint metal2 ; paint metal3
B 315.660 44.230 315.940 44.510 ; paint via2
B 315.610 44.180 315.990 44.560 ; paint metal3 ; paint metal4
B 315.660 44.230 315.940 44.510 ; paint via3
B 315.610 47.180 315.990 47.560 ; paint metal1 ; paint metal2
B 315.670 47.240 315.930 47.500 ; paint via1
B 315.610 47.180 315.990 47.560 ; paint metal2 ; paint metal3
B 315.660 47.230 315.940 47.510 ; paint via2
B 315.610 47.180 315.990 47.560 ; paint metal3 ; paint metal4
B 315.660 47.230 315.940 47.510 ; paint via3
B 315.610 50.180 315.990 50.560 ; paint metal1 ; paint metal2
B 315.670 50.240 315.930 50.500 ; paint via1
B 315.610 50.180 315.990 50.560 ; paint metal2 ; paint metal3
B 315.660 50.230 315.940 50.510 ; paint via2
B 315.610 50.180 315.990 50.560 ; paint metal3 ; paint metal4
B 315.660 50.230 315.940 50.510 ; paint via3
B 315.610 53.180 315.990 53.560 ; paint metal1 ; paint metal2
B 315.670 53.240 315.930 53.500 ; paint via1
B 315.610 53.180 315.990 53.560 ; paint metal2 ; paint metal3
B 315.660 53.230 315.940 53.510 ; paint via2
B 315.610 53.180 315.990 53.560 ; paint metal3 ; paint metal4
B 315.660 53.230 315.940 53.510 ; paint via3
B 315.610 56.180 315.990 56.560 ; paint metal1 ; paint metal2
B 315.670 56.240 315.930 56.500 ; paint via1
B 315.610 56.180 315.990 56.560 ; paint metal2 ; paint metal3
B 315.660 56.230 315.940 56.510 ; paint via2
B 315.610 56.180 315.990 56.560 ; paint metal3 ; paint metal4
B 315.660 56.230 315.940 56.510 ; paint via3
B 315.610 59.180 315.990 59.560 ; paint metal1 ; paint metal2
B 315.670 59.240 315.930 59.500 ; paint via1
B 315.610 59.180 315.990 59.560 ; paint metal2 ; paint metal3
B 315.660 59.230 315.940 59.510 ; paint via2
B 315.610 59.180 315.990 59.560 ; paint metal3 ; paint metal4
B 315.660 59.230 315.940 59.510 ; paint via3
B 315.610 62.180 315.990 62.560 ; paint metal1 ; paint metal2
B 315.670 62.240 315.930 62.500 ; paint via1
B 315.610 62.180 315.990 62.560 ; paint metal2 ; paint metal3
B 315.660 62.230 315.940 62.510 ; paint via2
B 315.610 62.180 315.990 62.560 ; paint metal3 ; paint metal4
B 315.660 62.230 315.940 62.510 ; paint via3
B 315.610 65.180 315.990 65.560 ; paint metal1 ; paint metal2
B 315.670 65.240 315.930 65.500 ; paint via1
B 315.610 65.180 315.990 65.560 ; paint metal2 ; paint metal3
B 315.660 65.230 315.940 65.510 ; paint via2
B 315.610 65.180 315.990 65.560 ; paint metal3 ; paint metal4
B 315.660 65.230 315.940 65.510 ; paint via3
B 315.610 68.180 315.990 68.560 ; paint metal1 ; paint metal2
B 315.670 68.240 315.930 68.500 ; paint via1
B 315.610 68.180 315.990 68.560 ; paint metal2 ; paint metal3
B 315.660 68.230 315.940 68.510 ; paint via2
B 315.610 68.180 315.990 68.560 ; paint metal3 ; paint metal4
B 315.660 68.230 315.940 68.510 ; paint via3
B 315.610 71.180 315.990 71.560 ; paint metal1 ; paint metal2
B 315.670 71.240 315.930 71.500 ; paint via1
B 315.610 71.180 315.990 71.560 ; paint metal2 ; paint metal3
B 315.660 71.230 315.940 71.510 ; paint via2
B 315.610 71.180 315.990 71.560 ; paint metal3 ; paint metal4
B 315.660 71.230 315.940 71.510 ; paint via3
B 315.610 74.180 315.990 74.560 ; paint metal1 ; paint metal2
B 315.670 74.240 315.930 74.500 ; paint via1
B 315.610 74.180 315.990 74.560 ; paint metal2 ; paint metal3
B 315.660 74.230 315.940 74.510 ; paint via2
B 315.610 74.180 315.990 74.560 ; paint metal3 ; paint metal4
B 315.660 74.230 315.940 74.510 ; paint via3
B 315.610 77.180 315.990 77.560 ; paint metal1 ; paint metal2
B 315.670 77.240 315.930 77.500 ; paint via1
B 315.610 77.180 315.990 77.560 ; paint metal2 ; paint metal3
B 315.660 77.230 315.940 77.510 ; paint via2
B 315.610 77.180 315.990 77.560 ; paint metal3 ; paint metal4
B 315.660 77.230 315.940 77.510 ; paint via3
B 315.610 80.180 315.990 80.560 ; paint metal1 ; paint metal2
B 315.670 80.240 315.930 80.500 ; paint via1
B 315.610 80.180 315.990 80.560 ; paint metal2 ; paint metal3
B 315.660 80.230 315.940 80.510 ; paint via2
B 315.610 80.180 315.990 80.560 ; paint metal3 ; paint metal4
B 315.660 80.230 315.940 80.510 ; paint via3
B 315.610 83.180 315.990 83.560 ; paint metal1 ; paint metal2
B 315.670 83.240 315.930 83.500 ; paint via1
B 315.610 83.180 315.990 83.560 ; paint metal2 ; paint metal3
B 315.660 83.230 315.940 83.510 ; paint via2
B 315.610 83.180 315.990 83.560 ; paint metal3 ; paint metal4
B 315.660 83.230 315.940 83.510 ; paint via3
B 315.610 86.180 315.990 86.560 ; paint metal1 ; paint metal2
B 315.670 86.240 315.930 86.500 ; paint via1
B 315.610 86.180 315.990 86.560 ; paint metal2 ; paint metal3
B 315.660 86.230 315.940 86.510 ; paint via2
B 315.610 86.180 315.990 86.560 ; paint metal3 ; paint metal4
B 315.660 86.230 315.940 86.510 ; paint via3
B 315.610 89.180 315.990 89.560 ; paint metal1 ; paint metal2
B 315.670 89.240 315.930 89.500 ; paint via1
B 315.610 89.180 315.990 89.560 ; paint metal2 ; paint metal3
B 315.660 89.230 315.940 89.510 ; paint via2
B 315.610 89.180 315.990 89.560 ; paint metal3 ; paint metal4
B 315.660 89.230 315.940 89.510 ; paint via3
B 315.610 92.180 315.990 92.560 ; paint metal1 ; paint metal2
B 315.670 92.240 315.930 92.500 ; paint via1
B 315.610 92.180 315.990 92.560 ; paint metal2 ; paint metal3
B 315.660 92.230 315.940 92.510 ; paint via2
B 315.610 92.180 315.990 92.560 ; paint metal3 ; paint metal4
B 315.660 92.230 315.940 92.510 ; paint via3
B 315.610 95.180 315.990 95.560 ; paint metal1 ; paint metal2
B 315.670 95.240 315.930 95.500 ; paint via1
B 315.610 95.180 315.990 95.560 ; paint metal2 ; paint metal3
B 315.660 95.230 315.940 95.510 ; paint via2
B 315.610 95.180 315.990 95.560 ; paint metal3 ; paint metal4
B 315.660 95.230 315.940 95.510 ; paint via3
B 315.610 98.180 315.990 98.560 ; paint metal1 ; paint metal2
B 315.670 98.240 315.930 98.500 ; paint via1
B 315.610 98.180 315.990 98.560 ; paint metal2 ; paint metal3
B 315.660 98.230 315.940 98.510 ; paint via2
B 315.610 98.180 315.990 98.560 ; paint metal3 ; paint metal4
B 315.660 98.230 315.940 98.510 ; paint via3
B 315.610 101.180 315.990 101.560 ; paint metal1 ; paint metal2
B 315.670 101.240 315.930 101.500 ; paint via1
B 315.610 101.180 315.990 101.560 ; paint metal2 ; paint metal3
B 315.660 101.230 315.940 101.510 ; paint via2
B 315.610 101.180 315.990 101.560 ; paint metal3 ; paint metal4
B 315.660 101.230 315.940 101.510 ; paint via3
B 315.610 104.180 315.990 104.560 ; paint metal1 ; paint metal2
B 315.670 104.240 315.930 104.500 ; paint via1
B 315.610 104.180 315.990 104.560 ; paint metal2 ; paint metal3
B 315.660 104.230 315.940 104.510 ; paint via2
B 315.610 104.180 315.990 104.560 ; paint metal3 ; paint metal4
B 315.660 104.230 315.940 104.510 ; paint via3
B 315.610 107.180 315.990 107.560 ; paint metal1 ; paint metal2
B 315.670 107.240 315.930 107.500 ; paint via1
B 315.610 107.180 315.990 107.560 ; paint metal2 ; paint metal3
B 315.660 107.230 315.940 107.510 ; paint via2
B 315.610 107.180 315.990 107.560 ; paint metal3 ; paint metal4
B 315.660 107.230 315.940 107.510 ; paint via3
B 315.610 110.180 315.990 110.560 ; paint metal1 ; paint metal2
B 315.670 110.240 315.930 110.500 ; paint via1
B 315.610 110.180 315.990 110.560 ; paint metal2 ; paint metal3
B 315.660 110.230 315.940 110.510 ; paint via2
B 315.610 110.180 315.990 110.560 ; paint metal3 ; paint metal4
B 315.660 110.230 315.940 110.510 ; paint via3
B 315.610 113.180 315.990 113.560 ; paint metal1 ; paint metal2
B 315.670 113.240 315.930 113.500 ; paint via1
B 315.610 113.180 315.990 113.560 ; paint metal2 ; paint metal3
B 315.660 113.230 315.940 113.510 ; paint via2
B 315.610 113.180 315.990 113.560 ; paint metal3 ; paint metal4
B 315.660 113.230 315.940 113.510 ; paint via3
B 315.610 116.180 315.990 116.560 ; paint metal1 ; paint metal2
B 315.670 116.240 315.930 116.500 ; paint via1
B 315.610 116.180 315.990 116.560 ; paint metal2 ; paint metal3
B 315.660 116.230 315.940 116.510 ; paint via2
B 315.610 116.180 315.990 116.560 ; paint metal3 ; paint metal4
B 315.660 116.230 315.940 116.510 ; paint via3
B 315.610 119.180 315.990 119.560 ; paint metal1 ; paint metal2
B 315.670 119.240 315.930 119.500 ; paint via1
B 315.610 119.180 315.990 119.560 ; paint metal2 ; paint metal3
B 315.660 119.230 315.940 119.510 ; paint via2
B 315.610 119.180 315.990 119.560 ; paint metal3 ; paint metal4
B 315.660 119.230 315.940 119.510 ; paint via3
B 315.610 122.180 315.990 122.560 ; paint metal1 ; paint metal2
B 315.670 122.240 315.930 122.500 ; paint via1
B 315.610 122.180 315.990 122.560 ; paint metal2 ; paint metal3
B 315.660 122.230 315.940 122.510 ; paint via2
B 315.610 122.180 315.990 122.560 ; paint metal3 ; paint metal4
B 315.660 122.230 315.940 122.510 ; paint via3
B 315.610 125.180 315.990 125.560 ; paint metal1 ; paint metal2
B 315.670 125.240 315.930 125.500 ; paint via1
B 315.610 125.180 315.990 125.560 ; paint metal2 ; paint metal3
B 315.660 125.230 315.940 125.510 ; paint via2
B 315.610 125.180 315.990 125.560 ; paint metal3 ; paint metal4
B 315.660 125.230 315.940 125.510 ; paint via3
B 315.610 128.180 315.990 128.560 ; paint metal1 ; paint metal2
B 315.670 128.240 315.930 128.500 ; paint via1
B 315.610 128.180 315.990 128.560 ; paint metal2 ; paint metal3
B 315.660 128.230 315.940 128.510 ; paint via2
B 315.610 128.180 315.990 128.560 ; paint metal3 ; paint metal4
B 315.660 128.230 315.940 128.510 ; paint via3
B 315.610 131.180 315.990 131.560 ; paint metal1 ; paint metal2
B 315.670 131.240 315.930 131.500 ; paint via1
B 315.610 131.180 315.990 131.560 ; paint metal2 ; paint metal3
B 315.660 131.230 315.940 131.510 ; paint via2
B 315.610 131.180 315.990 131.560 ; paint metal3 ; paint metal4
B 315.660 131.230 315.940 131.510 ; paint via3
B 315.610 134.180 315.990 134.560 ; paint metal1 ; paint metal2
B 315.670 134.240 315.930 134.500 ; paint via1
B 315.610 134.180 315.990 134.560 ; paint metal2 ; paint metal3
B 315.660 134.230 315.940 134.510 ; paint via2
B 315.610 134.180 315.990 134.560 ; paint metal3 ; paint metal4
B 315.660 134.230 315.940 134.510 ; paint via3
B 315.610 137.180 315.990 137.560 ; paint metal1 ; paint metal2
B 315.670 137.240 315.930 137.500 ; paint via1
B 315.610 137.180 315.990 137.560 ; paint metal2 ; paint metal3
B 315.660 137.230 315.940 137.510 ; paint via2
B 315.610 137.180 315.990 137.560 ; paint metal3 ; paint metal4
B 315.660 137.230 315.940 137.510 ; paint via3
B 315.610 140.180 315.990 140.560 ; paint metal1 ; paint metal2
B 315.670 140.240 315.930 140.500 ; paint via1
B 315.610 140.180 315.990 140.560 ; paint metal2 ; paint metal3
B 315.660 140.230 315.940 140.510 ; paint via2
B 315.610 140.180 315.990 140.560 ; paint metal3 ; paint metal4
B 315.660 140.230 315.940 140.510 ; paint via3
B 315.610 143.180 315.990 143.560 ; paint metal1 ; paint metal2
B 315.670 143.240 315.930 143.500 ; paint via1
B 315.610 143.180 315.990 143.560 ; paint metal2 ; paint metal3
B 315.660 143.230 315.940 143.510 ; paint via2
B 315.610 143.180 315.990 143.560 ; paint metal3 ; paint metal4
B 315.660 143.230 315.940 143.510 ; paint via3
B 315.610 146.180 315.990 146.560 ; paint metal1 ; paint metal2
B 315.670 146.240 315.930 146.500 ; paint via1
B 315.610 146.180 315.990 146.560 ; paint metal2 ; paint metal3
B 315.660 146.230 315.940 146.510 ; paint via2
B 315.610 146.180 315.990 146.560 ; paint metal3 ; paint metal4
B 315.660 146.230 315.940 146.510 ; paint via3
B 314.800 5.000 316.800 320.360
label VDPWR FreeSans 2um 90 0 0 c metal4
port make 51
port use power
port class bidirectional
B 151.595 153.760 151.975 154.140 ; paint metal3 ; paint metal4
B 151.645 153.810 151.925 154.090 ; paint via3
B 151.485 153.950 152.085 172.000 ; paint metal4
B 151.595 171.810 151.975 172.190 ; paint metal3 ; paint metal4
B 151.645 171.860 151.925 172.140 ; paint via3
B 151.785 171.700 331.240 172.300 ; paint metal3
B 331.050 171.810 331.430 172.190 ; paint metal3 ; paint metal4
B 331.100 171.860 331.380 172.140 ; paint via3
B 331.090 172.000 331.390 325.360 ; paint metal4
B 212.355 153.760 212.735 154.140 ; paint metal3 ; paint metal4
B 212.405 153.810 212.685 154.090 ; paint via3
B 212.245 153.950 212.845 173.600 ; paint metal4
B 212.355 173.410 212.735 173.790 ; paint metal3 ; paint metal4
B 212.405 173.460 212.685 173.740 ; paint via3
B 141.960 173.300 212.545 173.900 ; paint metal3
B 141.770 173.410 142.150 173.790 ; paint metal3 ; paint metal4
B 141.820 173.460 142.100 173.740 ; paint via3
B 141.810 173.600 142.110 325.360 ; paint metal4
B 217.655 152.960 218.035 153.340 ; paint metal3 ; paint metal4
B 217.705 153.010 217.985 153.290 ; paint via3
B 217.545 153.150 218.145 175.200 ; paint metal4
B 217.655 175.010 218.035 175.390 ; paint metal3 ; paint metal4
B 217.705 175.060 217.985 175.340 ; paint via3
B 134.680 174.900 217.845 175.500 ; paint metal3
B 134.490 175.010 134.870 175.390 ; paint metal3 ; paint metal4
B 134.540 175.060 134.820 175.340 ; paint via3
B 134.530 175.200 134.830 325.360 ; paint metal4
B 222.955 152.960 223.335 153.340 ; paint metal3 ; paint metal4
B 223.005 153.010 223.285 153.290 ; paint via3
B 222.845 153.150 223.445 176.800 ; paint metal4
B 222.955 176.610 223.335 176.990 ; paint metal3 ; paint metal4
B 223.005 176.660 223.285 176.940 ; paint via3
B 127.400 176.500 223.145 177.100 ; paint metal3
B 127.210 176.610 127.590 176.990 ; paint metal3 ; paint metal4
B 127.260 176.660 127.540 176.940 ; paint via3
B 127.250 176.800 127.550 325.360 ; paint metal4
B 228.255 152.960 228.635 153.340 ; paint metal3 ; paint metal4
B 228.305 153.010 228.585 153.290 ; paint via3
B 228.145 153.150 228.745 178.400 ; paint metal4
B 228.255 178.210 228.635 178.590 ; paint metal3 ; paint metal4
B 228.305 178.260 228.585 178.540 ; paint via3
B 120.120 178.100 228.445 178.700 ; paint metal3
B 119.930 178.210 120.310 178.590 ; paint metal3 ; paint metal4
B 119.980 178.260 120.260 178.540 ; paint via3
B 119.970 178.400 120.270 325.360 ; paint metal4
B 233.555 152.960 233.935 153.340 ; paint metal3 ; paint metal4
B 233.605 153.010 233.885 153.290 ; paint via3
B 233.445 153.150 234.045 180.000 ; paint metal4
B 233.555 179.810 233.935 180.190 ; paint metal3 ; paint metal4
B 233.605 179.860 233.885 180.140 ; paint via3
B 112.840 179.700 233.745 180.300 ; paint metal3
B 112.650 179.810 113.030 180.190 ; paint metal3 ; paint metal4
B 112.700 179.860 112.980 180.140 ; paint via3
B 112.690 180.000 112.990 325.360 ; paint metal4
B 238.855 152.960 239.235 153.340 ; paint metal3 ; paint metal4
B 238.905 153.010 239.185 153.290 ; paint via3
B 238.745 153.150 239.345 181.600 ; paint metal4
B 238.855 181.410 239.235 181.790 ; paint metal3 ; paint metal4
B 238.905 181.460 239.185 181.740 ; paint via3
B 105.560 181.300 239.045 181.900 ; paint metal3
B 105.370 181.410 105.750 181.790 ; paint metal3 ; paint metal4
B 105.420 181.460 105.700 181.740 ; paint via3
B 105.410 181.600 105.710 325.360 ; paint metal4
B 244.155 152.960 244.535 153.340 ; paint metal3 ; paint metal4
B 244.205 153.010 244.485 153.290 ; paint via3
B 244.045 153.150 244.645 183.200 ; paint metal4
B 244.155 183.010 244.535 183.390 ; paint metal3 ; paint metal4
B 244.205 183.060 244.485 183.340 ; paint via3
B 98.280 182.900 244.345 183.500 ; paint metal3
B 98.090 183.010 98.470 183.390 ; paint metal3 ; paint metal4
B 98.140 183.060 98.420 183.340 ; paint via3
B 98.130 183.200 98.430 325.360 ; paint metal4
B 249.455 152.960 249.835 153.340 ; paint metal3 ; paint metal4
B 249.505 153.010 249.785 153.290 ; paint via3
B 249.345 153.150 249.945 184.800 ; paint metal4
B 249.455 184.610 249.835 184.990 ; paint metal3 ; paint metal4
B 249.505 184.660 249.785 184.940 ; paint via3
B 200.200 184.500 249.645 185.100 ; paint metal3
B 200.010 184.610 200.390 184.990 ; paint metal3 ; paint metal4
B 200.060 184.660 200.340 184.940 ; paint via3
B 200.050 184.800 200.350 325.360 ; paint metal4
B 254.755 152.960 255.135 153.340 ; paint metal3 ; paint metal4
B 254.805 153.010 255.085 153.290 ; paint via3
B 254.645 153.150 255.245 186.400 ; paint metal4
B 254.755 186.210 255.135 186.590 ; paint metal3 ; paint metal4
B 254.805 186.260 255.085 186.540 ; paint via3
B 192.920 186.100 254.945 186.700 ; paint metal3
B 192.730 186.210 193.110 186.590 ; paint metal3 ; paint metal4
B 192.780 186.260 193.060 186.540 ; paint via3
B 192.770 186.400 193.070 325.360 ; paint metal4
B 260.055 152.960 260.435 153.340 ; paint metal3 ; paint metal4
B 260.105 153.010 260.385 153.290 ; paint via3
B 259.945 153.150 260.545 188.000 ; paint metal4
B 260.055 187.810 260.435 188.190 ; paint metal3 ; paint metal4
B 260.105 187.860 260.385 188.140 ; paint via3
B 185.640 187.700 260.245 188.300 ; paint metal3
B 185.450 187.810 185.830 188.190 ; paint metal3 ; paint metal4
B 185.500 187.860 185.780 188.140 ; paint via3
B 185.490 188.000 185.790 325.360 ; paint metal4
B 147.610 73.680 147.990 74.060 ; paint metal2 ; paint metal3
B 147.660 73.730 147.940 74.010 ; paint via2
B 147.610 73.680 147.990 74.060 ; paint metal3 ; paint metal4
B 147.660 73.730 147.940 74.010 ; paint via3
B 147.300 8.000 148.300 73.870 ; paint metal4
B 147.300 7.500 148.300 8.500 ; paint metal3
B 147.800 7.500 327.320 8.500 ; paint metal3
B 147.300 7.500 148.300 8.500 ; paint metal3 ; paint metal4
B 147.400 7.600 148.200 8.400 ; paint via3
B 326.820 7.500 327.820 8.500 ; paint metal3 ; paint metal4
B 326.920 7.600 327.720 8.400 ; paint via3
B 326.820 0.000 327.820 8.500 ; paint metal4
B 175.830 300.0 175.830 300.0
getcell gf180mcu_fd_sc_mcu7t5v0__filltie child 0 0 parent 175.830um 300.0um
select clear
B 176.950 300.0 176.950 300.0
getcell gf180mcu_fd_sc_mcu7t5v0__tiel child 0 0 parent 176.950um 300.0um
select clear
B 178.170 300.900 178.550 301.280 ; paint metal1 ; paint metal2
B 178.230 300.960 178.490 301.220 ; paint via1
B 178.170 300.900 178.550 301.280 ; paint metal2 ; paint metal3
B 178.220 300.950 178.500 301.230 ; paint via2
B 178.170 300.900 178.550 301.280 ; paint metal3 ; paint metal4
B 178.220 300.950 178.500 301.230 ; paint via3
B 178.210 301.090 178.510 325.360 ; paint metal4
B 168.550 300.0 168.550 300.0
getcell gf180mcu_fd_sc_mcu7t5v0__filltie child 0 0 parent 168.550um 300.0um
select clear
B 169.670 300.0 169.670 300.0
getcell gf180mcu_fd_sc_mcu7t5v0__tiel child 0 0 parent 169.670um 300.0um
select clear
B 170.890 300.900 171.270 301.280 ; paint metal1 ; paint metal2
B 170.950 300.960 171.210 301.220 ; paint via1
B 170.890 300.900 171.270 301.280 ; paint metal2 ; paint metal3
B 170.940 300.950 171.220 301.230 ; paint via2
B 170.890 300.900 171.270 301.280 ; paint metal3 ; paint metal4
B 170.940 300.950 171.220 301.230 ; paint via3
B 170.930 301.090 171.230 325.360 ; paint metal4
B 161.270 300.0 161.270 300.0
getcell gf180mcu_fd_sc_mcu7t5v0__filltie child 0 0 parent 161.270um 300.0um
select clear
B 162.390 300.0 162.390 300.0
getcell gf180mcu_fd_sc_mcu7t5v0__tiel child 0 0 parent 162.390um 300.0um
select clear
B 163.610 300.900 163.990 301.280 ; paint metal1 ; paint metal2
B 163.670 300.960 163.930 301.220 ; paint via1
B 163.610 300.900 163.990 301.280 ; paint metal2 ; paint metal3
B 163.660 300.950 163.940 301.230 ; paint via2
B 163.610 300.900 163.990 301.280 ; paint metal3 ; paint metal4
B 163.660 300.950 163.940 301.230 ; paint via3
B 163.650 301.090 163.950 325.360 ; paint metal4
B 153.990 300.0 153.990 300.0
getcell gf180mcu_fd_sc_mcu7t5v0__filltie child 0 0 parent 153.990um 300.0um
select clear
B 155.110 300.0 155.110 300.0
getcell gf180mcu_fd_sc_mcu7t5v0__tiel child 0 0 parent 155.110um 300.0um
select clear
B 156.330 300.900 156.710 301.280 ; paint metal1 ; paint metal2
B 156.390 300.960 156.650 301.220 ; paint via1
B 156.330 300.900 156.710 301.280 ; paint metal2 ; paint metal3
B 156.380 300.950 156.660 301.230 ; paint via2
B 156.330 300.900 156.710 301.280 ; paint metal3 ; paint metal4
B 156.380 300.950 156.660 301.230 ; paint via3
B 156.370 301.090 156.670 325.360 ; paint metal4
B 146.710 300.0 146.710 300.0
getcell gf180mcu_fd_sc_mcu7t5v0__filltie child 0 0 parent 146.710um 300.0um
select clear
B 147.830 300.0 147.830 300.0
getcell gf180mcu_fd_sc_mcu7t5v0__tiel child 0 0 parent 147.830um 300.0um
select clear
B 149.050 300.900 149.430 301.280 ; paint metal1 ; paint metal2
B 149.110 300.960 149.370 301.220 ; paint via1
B 149.050 300.900 149.430 301.280 ; paint metal2 ; paint metal3
B 149.100 300.950 149.380 301.230 ; paint via2
B 149.050 300.900 149.430 301.280 ; paint metal3 ; paint metal4
B 149.100 300.950 149.380 301.230 ; paint via3
B 149.090 301.090 149.390 325.360 ; paint metal4
B 88.470 300.0 88.470 300.0
getcell gf180mcu_fd_sc_mcu7t5v0__filltie child 0 0 parent 88.470um 300.0um
select clear
B 89.590 300.0 89.590 300.0
getcell gf180mcu_fd_sc_mcu7t5v0__tiel child 0 0 parent 89.590um 300.0um
select clear
B 90.810 300.900 91.190 301.280 ; paint metal1 ; paint metal2
B 90.870 300.960 91.130 301.220 ; paint via1
B 90.810 300.900 91.190 301.280 ; paint metal2 ; paint metal3
B 90.860 300.950 91.140 301.230 ; paint via2
B 90.810 300.900 91.190 301.280 ; paint metal3 ; paint metal4
B 90.860 300.950 91.140 301.230 ; paint via3
B 90.850 301.090 91.150 325.360 ; paint metal4
B 30.230 300.0 30.230 300.0
getcell gf180mcu_fd_sc_mcu7t5v0__filltie child 0 0 parent 30.230um 300.0um
select clear
B 31.350 300.0 31.350 300.0
getcell gf180mcu_fd_sc_mcu7t5v0__tiel child 0 0 parent 31.350um 300.0um
select clear
B 32.570 300.900 32.950 301.280 ; paint metal1 ; paint metal2
B 32.630 300.960 32.890 301.220 ; paint via1
B 32.570 300.900 32.950 301.280 ; paint metal2 ; paint metal3
B 32.620 300.950 32.900 301.230 ; paint via2
B 32.570 300.900 32.950 301.280 ; paint metal3 ; paint metal4
B 32.620 300.950 32.900 301.230 ; paint via3
B 32.610 301.090 32.910 325.360 ; paint metal4
B 81.200 300.0 81.200 300.0
getcell gf180mcu_fd_sc_mcu7t5v0__filltie child 0 0 parent 81.200um 300.0um
select clear
B 82.320 300.0 82.320 300.0
getcell gf180mcu_fd_sc_mcu7t5v0__tieh child 0 0 parent 82.320um 300.0um
select clear
B 83.530 302.660 83.910 303.040 ; paint metal1 ; paint metal2
B 83.590 302.720 83.850 302.980 ; paint via1
B 83.530 302.660 83.910 303.040 ; paint metal2 ; paint metal3
B 83.580 302.710 83.860 302.990 ; paint via2
B 83.530 302.660 83.910 303.040 ; paint metal3 ; paint metal4
B 83.580 302.710 83.860 302.990 ; paint via3
B 83.570 302.850 83.870 325.360 ; paint metal4
B 73.920 300.0 73.920 300.0
getcell gf180mcu_fd_sc_mcu7t5v0__filltie child 0 0 parent 73.920um 300.0um
select clear
B 75.040 300.0 75.040 300.0
getcell gf180mcu_fd_sc_mcu7t5v0__tieh child 0 0 parent 75.040um 300.0um
select clear
B 76.250 302.660 76.630 303.040 ; paint metal1 ; paint metal2
B 76.310 302.720 76.570 302.980 ; paint via1
B 76.250 302.660 76.630 303.040 ; paint metal2 ; paint metal3
B 76.300 302.710 76.580 302.990 ; paint via2
B 76.250 302.660 76.630 303.040 ; paint metal3 ; paint metal4
B 76.300 302.710 76.580 302.990 ; paint via3
B 76.290 302.850 76.590 325.360 ; paint metal4
B 66.640 300.0 66.640 300.0
getcell gf180mcu_fd_sc_mcu7t5v0__filltie child 0 0 parent 66.640um 300.0um
select clear
B 67.760 300.0 67.760 300.0
getcell gf180mcu_fd_sc_mcu7t5v0__tieh child 0 0 parent 67.760um 300.0um
select clear
B 68.970 302.660 69.350 303.040 ; paint metal1 ; paint metal2
B 69.030 302.720 69.290 302.980 ; paint via1
B 68.970 302.660 69.350 303.040 ; paint metal2 ; paint metal3
B 69.020 302.710 69.300 302.990 ; paint via2
B 68.970 302.660 69.350 303.040 ; paint metal3 ; paint metal4
B 69.020 302.710 69.300 302.990 ; paint via3
B 69.010 302.850 69.310 325.360 ; paint metal4
B 59.360 300.0 59.360 300.0
getcell gf180mcu_fd_sc_mcu7t5v0__filltie child 0 0 parent 59.360um 300.0um
select clear
B 60.480 300.0 60.480 300.0
getcell gf180mcu_fd_sc_mcu7t5v0__tieh child 0 0 parent 60.480um 300.0um
select clear
B 61.690 302.660 62.070 303.040 ; paint metal1 ; paint metal2
B 61.750 302.720 62.010 302.980 ; paint via1
B 61.690 302.660 62.070 303.040 ; paint metal2 ; paint metal3
B 61.740 302.710 62.020 302.990 ; paint via2
B 61.690 302.660 62.070 303.040 ; paint metal3 ; paint metal4
B 61.740 302.710 62.020 302.990 ; paint via3
B 61.730 302.850 62.030 325.360 ; paint metal4
B 52.080 300.0 52.080 300.0
getcell gf180mcu_fd_sc_mcu7t5v0__filltie child 0 0 parent 52.080um 300.0um
select clear
B 53.200 300.0 53.200 300.0
getcell gf180mcu_fd_sc_mcu7t5v0__tieh child 0 0 parent 53.200um 300.0um
select clear
B 54.410 302.660 54.790 303.040 ; paint metal1 ; paint metal2
B 54.470 302.720 54.730 302.980 ; paint via1
B 54.410 302.660 54.790 303.040 ; paint metal2 ; paint metal3
B 54.460 302.710 54.740 302.990 ; paint via2
B 54.410 302.660 54.790 303.040 ; paint metal3 ; paint metal4
B 54.460 302.710 54.740 302.990 ; paint via3
B 54.450 302.850 54.750 325.360 ; paint metal4
B 44.800 300.0 44.800 300.0
getcell gf180mcu_fd_sc_mcu7t5v0__filltie child 0 0 parent 44.800um 300.0um
select clear
B 45.920 300.0 45.920 300.0
getcell gf180mcu_fd_sc_mcu7t5v0__tieh child 0 0 parent 45.920um 300.0um
select clear
B 47.130 302.660 47.510 303.040 ; paint metal1 ; paint metal2
B 47.190 302.720 47.450 302.980 ; paint via1
B 47.130 302.660 47.510 303.040 ; paint metal2 ; paint metal3
B 47.180 302.710 47.460 302.990 ; paint via2
B 47.130 302.660 47.510 303.040 ; paint metal3 ; paint metal4
B 47.180 302.710 47.460 302.990 ; paint via3
B 47.170 302.850 47.470 325.360 ; paint metal4
B 37.520 300.0 37.520 300.0
getcell gf180mcu_fd_sc_mcu7t5v0__filltie child 0 0 parent 37.520um 300.0um
select clear
B 38.640 300.0 38.640 300.0
getcell gf180mcu_fd_sc_mcu7t5v0__tieh child 0 0 parent 38.640um 300.0um
select clear
B 39.850 302.660 40.230 303.040 ; paint metal1 ; paint metal2
B 39.910 302.720 40.170 302.980 ; paint via1
B 39.850 302.660 40.230 303.040 ; paint metal2 ; paint metal3
B 39.900 302.710 40.180 302.990 ; paint via2
B 39.850 302.660 40.230 303.040 ; paint metal3 ; paint metal4
B 39.900 302.710 40.180 302.990 ; paint via3
B 39.890 302.850 40.190 325.360 ; paint metal4
B 30.230 299.700 179.190 300.300 ; paint metal1
B 30.230 303.620 316.800 304.220 ; paint metal1
B 145.410 299.810 145.790 300.190 ; paint metal1 ; paint metal2
B 145.470 299.870 145.730 300.130 ; paint via1
B 145.410 299.810 145.790 300.190 ; paint metal2 ; paint metal3
B 145.460 299.860 145.740 300.140 ; paint via2
B 145.410 299.810 145.790 300.190 ; paint metal3 ; paint metal4
B 145.460 299.860 145.740 300.140 ; paint via3
B 315.610 303.730 315.990 304.110 ; paint metal1 ; paint metal2
B 315.670 303.790 315.930 304.050 ; paint via1
B 315.610 303.730 315.990 304.110 ; paint metal2 ; paint metal3
B 315.660 303.780 315.940 304.060 ; paint via2
B 315.610 303.730 315.990 304.110 ; paint metal3 ; paint metal4
B 315.660 303.780 315.940 304.060 ; paint via3
select clear
save tt_um_tomprus00_flash_adc_3b
