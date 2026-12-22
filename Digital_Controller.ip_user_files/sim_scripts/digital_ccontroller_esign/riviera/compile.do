transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib riviera/xil_defaultlib

vmap xil_defaultlib riviera/xil_defaultlib

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/rsb/busdef" -l xil_defaultlib \
"../../../bd/digital_ccontroller_esign/sim/digital_ccontroller_esign.v" \


vlog -work xil_defaultlib \
"glbl.v"

