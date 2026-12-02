# AntMiner ControlBoard XC7Z010, banks 34 and 35 are VCCO 3.3 V.
# Oscillators Y2 and Y3 are 40 MHz, powered from 3.3 V.

# Y3 -> R51 -> BANK34_L13P_MRCC_100M, ball N18, IO_L13P_T2_MRCC_34.
set_property PACKAGE_PIN N18 [get_ports clk_y3]
set_property IOSTANDARD LVCMOS33 [get_ports clk_y3]
create_clock -name clk_y3 -period 25.000 [get_ports clk_y3]

# Y2 -> R49 -> net BANK35_L12P_MRCC_100M, ball K17.
# K17 is IO_L12P_T1_MRCC_35, the P side. K18 is CLOCK_OUT to TP1.
set_property PACKAGE_PIN K17 [get_ports clk_y2]
set_property IOSTANDARD LVCMOS33 [get_ports clk_y2]
create_clock -name clk_y2 -period 25.000 [get_ports clk_y2]

set_clock_groups -asynchronous -group [get_clocks clk_y2] -group [get_clocks clk_y3]

# D5..D8, green, cathode on the pin, anode to 3.3 V through 220 ohm. Active low.
set_property PACKAGE_PIN M19 [get_ports led_d5]
set_property PACKAGE_PIN M17 [get_ports led_d6]
set_property PACKAGE_PIN F16 [get_ports led_d7]
set_property PACKAGE_PIN L19 [get_ports led_d8]
set_property IOSTANDARD LVCMOS33 [get_ports {led_d5 led_d6 led_d7 led_d8}]
set_property DRIVE 8 [get_ports {led_d5 led_d6 led_d7 led_d8}]
set_property SLEW SLOW [get_ports {led_d5 led_d6 led_d7 led_d8}]

# CFGBVS is tied to 3.3 V. Do not pull unused PL pins.
set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]
set_property BITSTREAM.CONFIG.UNUSEDPIN PULLNONE [current_design]
