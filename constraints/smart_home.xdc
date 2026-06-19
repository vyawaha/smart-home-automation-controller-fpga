## Clock

set_property PACKAGE_PIN W5 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]

create_clock -period 10.000 -name sys_clk [get_ports clk]

## Reset

set_property PACKAGE_PIN U18 [get_ports rst_n]
set_property IOSTANDARD LVCMOS33 [get_ports rst_n]

## Inputs

set_property PACKAGE_PIN V17 [get_ports pir]
set_property IOSTANDARD LVCMOS33 [get_ports pir]

set_property PACKAGE_PIN V16 [get_ports dark]
set_property IOSTANDARD LVCMOS33 [get_ports dark]

set_property PACKAGE_PIN W16 [get_ports temp_high]
set_property IOSTANDARD LVCMOS33 [get_ports temp_high]

set_property PACKAGE_PIN W17 [get_ports door_open]
set_property IOSTANDARD LVCMOS33 [get_ports door_open]

set_property PACKAGE_PIN W15 [get_ports security_mode]
set_property IOSTANDARD LVCMOS33 [get_ports security_mode]

## Outputs

set_property PACKAGE_PIN U16 [get_ports light_pwm]
set_property IOSTANDARD LVCMOS33 [get_ports light_pwm]

set_property PACKAGE_PIN E19 [get_ports fan_pwm]
set_property IOSTANDARD LVCMOS33 [get_ports fan_pwm]

set_property PACKAGE_PIN U19 [get_ports ac_control]
set_property IOSTANDARD LVCMOS33 [get_ports ac_control]

set_property PACKAGE_PIN V19 [get_ports alarm]
set_property IOSTANDARD LVCMOS33 [get_ports alarm]