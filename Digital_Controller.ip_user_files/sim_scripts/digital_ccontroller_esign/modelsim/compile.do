vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xil_defaultlib

vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/rsb/busdef" \
"../../../bd/digital_ccontroller_esign/sim/digital_ccontroller_esign.v" \


vlog -work xil_defaultlib \
"glbl.v"

