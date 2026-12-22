vlib questa_lib/work
vlib questa_lib/msim

vlib questa_lib/msim/xil_defaultlib

vmap xil_defaultlib questa_lib/msim/xil_defaultlib

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/rsb/busdef" \
"../../../bd/digital_ccontroller_esign/sim/digital_ccontroller_esign.v" \


vlog -work xil_defaultlib \
"glbl.v"

