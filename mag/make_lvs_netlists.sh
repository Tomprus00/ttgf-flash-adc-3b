#!/bin/bash
# Regenerates mag/netlist/<cell>.spice from xschem with the same flags sak-lvs uses,
# but with the project xschemrc so our own symbols (inv.sym, nand2.sym, ...) are found.
# Usage (in the container):  cd /foss/designs/flash_adc/mag && ./make_lvs_netlists.sh [cell ...]
cd "$(dirname "$0")/../xschem" || exit 1
OUT=/foss/designs/flash_adc/mag/netlist
CELLS=${@:-inv nand2 buffer inv6 clkbuf sr_latch comparator encoder flash_core tt_um_tomprus00_flash_adc_3b}
for c in $CELLS; do
  xschem -s -r -x -q --rcfile ./xschemrc \
    --command "set spiceprefix 1; set lvs_netlist 0; set top_is_subckt 1; set lvs_ignore 1; set ev_precision 5; set netlist_dir $OUT; xschem set netlist_name $c.spice; xschem netlist" \
    $c.sch >/dev/null 2>&1
  sed -i '/^\.save/d' $OUT/$c.spice
  # std cells (TT tie cells) are black boxes in xschem: append their PDK subcircuits for LVS
  SC=$PDK_ROOT/$PDK/libs.ref/gf180mcu_fd_sc_mcu7t5v0/spice/gf180mcu_fd_sc_mcu7t5v0.spice
  for sc in $(grep -o 'gf180mcu_fd_sc_mcu7t5v0__[a-z0-9_]*' $OUT/$c.spice | sort -u); do
    grep -qi "^\.subckt $sc " $OUT/$c.spice || awk -v s="$sc" 'toupper($1)==".SUBCKT" && $2==s {p=1} p {print} p && toupper($1)==".ENDS" {p=0}' $SC >> $OUT/$c.spice
  done
  if grep -q MISSING $OUT/$c.spice; then echo "$c: MISSING symbols!"; else echo "$c: ok"; fi
done
