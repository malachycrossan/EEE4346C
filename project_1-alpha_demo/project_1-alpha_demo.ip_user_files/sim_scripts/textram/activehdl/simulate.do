onbreak {quit -force}
onerror {quit -force}

asim -t 1ps +access +r +m+textram -L xil_defaultlib -L xpm -L blk_mem_gen_v8_4_1 -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.textram xil_defaultlib.glbl

do {wave.do}

view wave
view structure

do {textram.udo}

run -all

endsim

quit -force
