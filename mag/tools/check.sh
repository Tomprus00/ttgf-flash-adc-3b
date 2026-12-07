#!/bin/bash
# DRC (magic, full hierarchy) + LVS (sak-lvs vs mag/netlist) for the given cells. Run in mag/.
for c in "$@"; do
  printf "load $c\nselect top cell\nexpand\ndrc check\ndrc catchup\nputs \"DRC $c = [drc list count total]\"\nputs \"WHY [drc listall why]\"\nquit -noprompt\n" > /tmp/chk_$c.tcl
  magic -dnull -noconsole -rcfile $PDK_ROOT/$PDK/libs.tech/magic/gf180mcuD.magicrc /tmp/chk_$c.tcl 2>&1 | grep -E "^DRC|^WHY" | cut -c1-400
  r=$(sak-lvs.sh -s netlist/$c.spice -l $c.mag -c $c 2>&1 | grep -E "LVS is OK|ERRORS FOUND")
  echo "LVS $c = $r"
done
