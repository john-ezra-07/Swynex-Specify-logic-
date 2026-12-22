transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

asim +access +r +m+digital_ccontroller_esign  -L xil_defaultlib -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.digital_ccontroller_esign xil_defaultlib.glbl

do {digital_ccontroller_esign.udo}

run 1000ns

endsim

quit -force
