onbreak {quit -f}
onerror {quit -f}

vsim  -lib xil_defaultlib digital_ccontroller_esign_opt

set NumericStdNoWarnings 1
set StdArithNoWarnings 1

do {wave.do}

view wave
view structure
view signals

do {digital_ccontroller_esign.udo}

run 1000ns

quit -force
