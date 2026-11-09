## This file is a general .xdc for the Basys3 rev B board
## To use it in a project:
## - uncomment the lines corresponding to used pins
## - rename the used ports (in each line, after get_ports) according to the top level signal names in the project

## Clock signal
#set_property PACKAGE_PIN W5 [get_ports CLK_in]							
	#set_property IOSTANDARD LVCMOS33 [get_ports CLK_in]
	#create_clock -period 10.00 -name sys_clk_pin -waveform {0 5} -add [get_ports CLK_in]
 
## Switches
set_property PACKAGE_PIN V17 [get_ports {switch_port[0]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {switch_port[0]}]
set_property PACKAGE_PIN V16 [get_ports {switch_port[1]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {switch_port[1]}]
set_property PACKAGE_PIN W16 [get_ports {switch_port[2]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {switch_port[2]}]
set_property PACKAGE_PIN W17 [get_ports {switch_port[3]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {switch_port[3]}]
set_property PACKAGE_PIN W15 [get_ports {switch_port[4]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {switch_port[4]}]
set_property PACKAGE_PIN V15 [get_ports {switch_port[5]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {switch_port[5]}]
set_property PACKAGE_PIN W14 [get_ports {switch_port[6]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {switch_port[6]}]
set_property PACKAGE_PIN W13 [get_ports {switch_port[7]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {switch_port[7]}]
 
## LEDs
set_property PACKAGE_PIN U16 [get_ports {led_port[0]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {led_port[0]}]
set_property PACKAGE_PIN E19 [get_ports {led_port[1]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {led_port[1]}]
set_property PACKAGE_PIN U19 [get_ports {led_port[2]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {led_port[2]}]
set_property PACKAGE_PIN V19 [get_ports {led_port[3]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {led_port[3]}]
set_property PACKAGE_PIN W18 [get_ports {led_port[4]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {led_port[4]}]
set_property PACKAGE_PIN U15 [get_ports {led_port[5]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {led_port[5]}]
set_property PACKAGE_PIN U14 [get_ports {led_port[6]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {led_port[6]}]
set_property PACKAGE_PIN V14 [get_ports {led_port[7]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {led_port[7]}]


#set_property PACKAGE_PIN V7 [get_ports indicate]							
	#set_property IOSTANDARD LVCMOS33 [get_ports indicate]


##Buttons
#btnL
#set_property PACKAGE_PIN W19 [get_ports rst]						
	#set_property IOSTANDARD LVCMOS33 [get_ports rst];
#btnR
#set_property PACKAGE_PIN T17 [get_ports mode]						
	#set_property IOSTANDARD LVCMOS33 [get_ports mode];


##Pmod Header JA
##Sch name = JA1
#set_property PACKAGE_PIN J1 [get_ports {pin_port[0]}]					
	#set_property IOSTANDARD LVCMOS33 [get_ports {pin_port[0]}]
##Sch name = JA2
#set_property PACKAGE_PIN L2 [get_ports {pin_port[1]}]					
	#set_property IOSTANDARD LVCMOS33 [get_ports {pin_port[1]}]
##Sch name = JA3
#set_property PACKAGE_PIN J2 [get_ports {pin_port[2]}]					
	#set_property IOSTANDARD LVCMOS33 [get_ports {pin_port[2]}]
##Sch name = JA4
#set_property PACKAGE_PIN G2 [get_ports {pin_port[3]}]					
	#set_property IOSTANDARD LVCMOS33 [get_ports {pin_port[3]}]
##Sch name = JA7
#set_property PACKAGE_PIN H1 [get_ports {pin_port[4]}]					
	#set_property IOSTANDARD LVCMOS33 [get_ports {pin_port[4]}]
##Sch name = JA8
#set_property PACKAGE_PIN K2 [get_ports {pin_port[5]}]					
	#set_property IOSTANDARD LVCMOS33 [get_ports {pin_port[5]}]
##Sch name = JA9
#set_property PACKAGE_PIN H2 [get_ports {pin_port[6]}]					
	#set_property IOSTANDARD LVCMOS33 [get_ports {pin_port[6]}]
##Sch name = JA10
#set_property PACKAGE_PIN G3 [get_ports {pin_port[7]}]					
	#set_property IOSTANDARD LVCMOS33 [get_ports {pin_port[7]}]


##Pmod Header JB
##Sch name = JB1
#set_property PACKAGE_PIN A14 [get_ports {outpin_port[0]}]					
	#set_property IOSTANDARD LVCMOS33 [get_ports {outpin_port[0]}]
##Sch name = JB2
#set_property PACKAGE_PIN A16 [get_ports {outpin_port[1]}]					
	#set_property IOSTANDARD LVCMOS33 [get_ports {outpin_port[1]}]
##Sch name = JB3
#set_property PACKAGE_PIN B15 [get_ports {outpin_port[2]}]					
	#set_property IOSTANDARD LVCMOS33 [get_ports {outpin_port[2]}]
##Sch name = JB4
#set_property PACKAGE_PIN B16 [get_ports {outpin_port[3]}]					
	#set_property IOSTANDARD LVCMOS33 [get_ports {outpin_port[3]}]
##Sch name = JB7
#set_property PACKAGE_PIN A15 [get_ports {outpin_port[4]}]					
	#set_property IOSTANDARD LVCMOS33 [get_ports {outpin_port[4]}]
##Sch name = JB8
#set_property PACKAGE_PIN A17 [get_ports {outpin_port[5]}]					
	#set_property IOSTANDARD LVCMOS33 [get_ports {outpin_port[5]}]
##Sch name = JB9
#set_property PACKAGE_PIN C15 [get_ports {outpin_port[6]}]					
	#set_property IOSTANDARD LVCMOS33 [get_ports {outpin_port[6]}]
##Sch name = JB10 
#set_property PACKAGE_PIN C16 [get_ports {outpin_port[7]}]					
	#set_property IOSTANDARD LVCMOS33 [get_ports {outpin_port[7]}]
	
create_pblock pblock_1
resize_pblock [get_pblocks pblock_1] -add {CLOCKREGION_X0Y0:CLOCKREGION_X0Y0}



