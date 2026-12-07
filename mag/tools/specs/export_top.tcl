# TT deliverables from the generated top cell (run in mag/)

addpath $::env(PDK_ROOT)/$::env(PDK)/libs.ref/gf180mcu_fd_sc_mcu7t5v0/mag
load tt_um_tomprus00_flash_adc_3b
select top cell
expand
gds write gds/tt_um_tomprus00_flash_adc_3b.gds
lef write lef/tt_um_tomprus00_flash_adc_3b.lef -hide -pinonly
quit -noprompt
