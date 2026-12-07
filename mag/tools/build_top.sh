#!/bin/bash
# Rebuild the TT top cell from the template, check it, and write GDS/LEF.  Run in mag/ (container, sak-pdk sourced).
set -e
c=tt_um_tomprus00_flash_adc_3b
python3 tools/top_gen.py
cp tools/specs/tt_top_template.mag $c.mag
magic -dnull -noconsole -rcfile $PDK_ROOT/$PDK/libs.tech/magic/gf180mcuD.magicrc tools/specs/top.tcl > /tmp/build_top.log 2>&1 || true
printf "load $c\nselect top cell\nexpand\ndrc check\ndrc catchup\nputs \"DRC $c = [drc list count total]\"\nquit -noprompt\n" > /tmp/chk_top.tcl
magic -dnull -noconsole -rcfile $PDK_ROOT/$PDK/libs.tech/magic/gf180mcuD.magicrc /tmp/chk_top.tcl 2>&1 | grep "^DRC"
sak-lvs.sh -s netlist/$c.spice -l $c.mag -c $c 2>&1 | grep -E "LVS is OK|ERRORS FOUND"
magic -dnull -noconsole -rcfile $PDK_ROOT/$PDK/libs.tech/magic/gf180mcuD.magicrc tools/specs/export_top.tcl > /tmp/export_top.log 2>&1 || true
ls -la gds/$c.gds lef/$c.lef
