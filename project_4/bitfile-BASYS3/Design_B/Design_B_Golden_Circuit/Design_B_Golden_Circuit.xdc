## This file is a general .xdc for the Basys3 rev B board
## To use it in a project:
## - uncomment the lines corresponding to used pins
## - rename the used ports (in each line, after get_ports) according to the top level signal names in the project

# Clock signal
set_property PACKAGE_PIN W5 [get_ports CK]							
	set_property IOSTANDARD LVCMOS33 [get_ports CK]
	create_clock -add -name sys_clk_pin -period 10.00 -waveform {0 5} [get_ports CK]
	

#Pmod Header JA
#Sch name = JA1
set_property PACKAGE_PIN J1 [get_ports {CK_out}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {CK_out}]
#Sch name = JA2
set_property PACKAGE_PIN L2 [get_ports {test_se}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {test_se}]
#Sch name = JA3
set_property PACKAGE_PIN J2 [get_ports {test_si}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {test_si}]
#Sch name = JA4
set_property PACKAGE_PIN G2 [get_ports {test_so}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {test_so}]
	
#Pmod Header JB
#Sch name = JB1
set_property PACKAGE_PIN A14 [get_ports {rst}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {rst}]
#Sch name = JB2
set_property PACKAGE_PIN A16 [get_ports {in_port[4]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {in_port[4]}]
#Sch name = JB3
set_property PACKAGE_PIN B15 [get_ports {in_port[3]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {in_port[3]}]
#Sch name = JB4
set_property PACKAGE_PIN B16 [get_ports {in_port[2]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {in_port[2]}]
#Sch name = JB7
set_property PACKAGE_PIN A15 [get_ports {in_port[1]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {in_port[1]}]
#Sch name = JB8
set_property PACKAGE_PIN A17 [get_ports {in_port[0]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {in_port[0]}]

#Pmod Header JC
#Sch name = JC1
set_property PACKAGE_PIN K17 [get_ports {out_port[5]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {out_port[5]}]
#Sch name = JC2
set_property PACKAGE_PIN M18 [get_ports {out_port[4]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {out_port[4]}]
#Sch name = JC3
set_property PACKAGE_PIN N17 [get_ports {out_port[3]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {out_port[3]}]
#Sch name = JC4
set_property PACKAGE_PIN P18 [get_ports {out_port[2]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {out_port[2]}]
#Sch name = JC7
set_property PACKAGE_PIN L17 [get_ports {out_port[1]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {out_port[1]}]
#Sch name = JC8
set_property PACKAGE_PIN M19 [get_ports {out_port[0]}]					
	set_property IOSTANDARD LVCMOS33 [get_ports {out_port[0]}]	
