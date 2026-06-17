## Clock signal - Basys 3 100 MHz clock
set_property PACKAGE_PIN W5 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -period 10.000 -name sys_clk_pin -waveform {0.000 5.000} [get_ports clk]

## Reset button
set_property PACKAGE_PIN U18 [get_ports reset_n]
set_property IOSTANDARD LVCMOS33 [get_ports reset_n]

## Input buttons/switches
set_property PACKAGE_PIN T18 [get_ports sensor_ns_btn]
set_property IOSTANDARD LVCMOS33 [get_ports sensor_ns_btn]

set_property PACKAGE_PIN W19 [get_ports sensor_ew_btn]
set_property IOSTANDARD LVCMOS33 [get_ports sensor_ew_btn]

set_property PACKAGE_PIN T17 [get_ports ped_btn]
set_property IOSTANDARD LVCMOS33 [get_ports ped_btn]

set_property PACKAGE_PIN U17 [get_ports emergency_btn]
set_property IOSTANDARD LVCMOS33 [get_ports emergency_btn]

set_property PACKAGE_PIN V17 [get_ports night_mode_sw]
set_property IOSTANDARD LVCMOS33 [get_ports night_mode_sw]

## LEDs
set_property PACKAGE_PIN U16 [get_ports ns_red]
set_property IOSTANDARD LVCMOS33 [get_ports ns_red]

set_property PACKAGE_PIN E19 [get_ports ns_yellow]
set_property IOSTANDARD LVCMOS33 [get_ports ns_yellow]

set_property PACKAGE_PIN U19 [get_ports ns_green]
set_property IOSTANDARD LVCMOS33 [get_ports ns_green]

set_property PACKAGE_PIN V19 [get_ports ew_red]
set_property IOSTANDARD LVCMOS33 [get_ports ew_red]

set_property PACKAGE_PIN W18 [get_ports ew_yellow]
set_property IOSTANDARD LVCMOS33 [get_ports ew_yellow]

set_property PACKAGE_PIN U15 [get_ports ew_green]
set_property IOSTANDARD LVCMOS33 [get_ports ew_green]

set_property PACKAGE_PIN U14 [get_ports ped_walk]
set_property IOSTANDARD LVCMOS33 [get_ports ped_walk]

set_property PACKAGE_PIN V14 [get_ports ped_stop]
set_property IOSTANDARD LVCMOS33 [get_ports ped_stop]