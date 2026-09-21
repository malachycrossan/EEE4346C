onbreak {quit -f}
onerror {quit -f}

vsim -t 1ps -lib xil_defaultlib logorom_opt

do {wave.do}

view wave
view structure
view signals

do {logorom.udo}

run -all

quit -force
