# Parasitic (C + coupling C) extraction of the whole TT top cell, run in mag/
addpath $::env(PDK_ROOT)/$::env(PDK)/libs.ref/gf180mcu_fd_sc_mcu7t5v0/mag
load tt_um_tomprus00_flash_adc_3b
select top cell
expand
extract path ../sim/pex/ext
extract do capacitance
extract do coupling
extract all
ext2spice extresist off
ext2spice hierarchy off
ext2spice cthresh 0.01
ext2spice scale off
ext2spice subcircuit top on
ext2spice -p ../sim/pex/ext -o ../sim/pex/tt_um_tomprus00_flash_adc_3b_pex.spice
quit -noprompt
