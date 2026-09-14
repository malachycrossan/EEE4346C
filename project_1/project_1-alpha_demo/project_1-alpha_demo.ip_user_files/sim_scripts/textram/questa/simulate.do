onbreak {quit -f}
onerror {quit -f}

vsim -t 1ps -lib xil_defaultlib textram_opt

do {wave.do}

view wave
view structure
view signals

do {textram.udo}

run -all

quit -force
