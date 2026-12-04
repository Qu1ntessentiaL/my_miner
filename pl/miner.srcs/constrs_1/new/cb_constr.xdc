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

# FAN1..FAN6 are 4-pin headers. Pin 4 of every header is the same PWM net.
# Pin 3 is that header's tachometer. Bank 35, LVCMOS33.
# FAN1 SPEED1 F19, FAN2 SPEED4 G18, FAN3 SPEED2 F20,
# FAN4 SPEED5 J20, FAN5 SPEED3 G17, FAN6 SPEED6 H20.
set_property PACKAGE_PIN J18 [get_ports fan_pwm]
set_property PACKAGE_PIN F19 [get_ports fan1_tach]
set_property PACKAGE_PIN G18 [get_ports fan2_tach]
set_property PACKAGE_PIN F20 [get_ports fan3_tach]
set_property PACKAGE_PIN J20 [get_ports fan4_tach]
set_property PACKAGE_PIN G17 [get_ports fan5_tach]
set_property PACKAGE_PIN H20 [get_ports fan6_tach]
set_property IOSTANDARD LVCMOS33 [get_ports {fan_pwm fan1_tach fan2_tach fan3_tach fan4_tach fan5_tach fan6_tach}]
set_property DRIVE 8 [get_ports fan_pwm]
set_property SLEW SLOW [get_ports fan_pwm]

# D5..D8, green, cathode on the pin, anode to 3.3 V through 220 ohm. Active low.
set_property PACKAGE_PIN M19 [get_ports led_d5]
set_property PACKAGE_PIN M17 [get_ports led_d6]
set_property PACKAGE_PIN F16 [get_ports led_d7]
set_property PACKAGE_PIN L19 [get_ports led_d8]
set_property IOSTANDARD LVCMOS33 [get_ports {led_d5 led_d6 led_d7 led_d8}]
set_property DRIVE 8 [get_ports {led_d5 led_d6 led_d7 led_d8}]
set_property SLEW SLOW [get_ports {led_d5 led_d6 led_d7 led_d8}]

# Nine hash-board headers on bank 34. PLUG and RXD are inputs, RST and TXD are outputs.
# Balls are the package pins of the net names (L1P is T11, and so on).
set hash_pins {
    plug1 T11
    rst1  T10
    txd1  T12
    rxd1  U12
    plug2 R19
    rst2  V13
    txd2  V12
    rxd2  W13
    plug3 T14
    rst3  T15
    txd3  P14
    rxd3  R14
    plug4 Y16
    rst4  Y17
    txd4  W14
    rxd4  Y14
    plug5 T16
    rst5  U17
    txd5  V15
    rxd5  W15
    plug6 U14
    rst6  U15
    txd6  U18
    rxd6  U19
    plug7 T20
    rst7  U20
    txd7  V20
    rxd7  W20
    plug8 Y18
    rst8  Y19
    txd8  V16
    rxd8  W16
    plug9 R16
    rst9  R17
    txd9  T17
    rxd9  R18
}
foreach {port pin} $hash_pins {
    set_property PACKAGE_PIN $pin [get_ports $port]
    set_property IOSTANDARD LVCMOS33 [get_ports $port]
}
set_property DRIVE 8 [get_ports {rst1 rst2 rst3 rst4 rst5 rst6 rst7 rst8 rst9}]
set_property DRIVE 8 [get_ports {txd1 txd2 txd3 txd4 txd5 txd6 txd7 txd8 txd9}]
set_property SLEW SLOW [get_ports {rst1 rst2 rst3 rst4 rst5 rst6 rst7 rst8 rst9}]
set_property SLEW SLOW [get_ports {txd1 txd2 txd3 txd4 txd5 txd6 txd7 txd8 txd9}]

# Shared I2C on the hash-board headers. Released by the FPGA, pulled up on the board.
set_property PACKAGE_PIN W18 [get_ports scl1]
set_property PACKAGE_PIN W19 [get_ports sda1]
set_property PACKAGE_PIN N17 [get_ports scl2]
set_property PACKAGE_PIN P18 [get_ports sda2]
set_property IOSTANDARD LVCMOS33 [get_ports {scl1 sda1 scl2 sda2}]
set_property PULLUP true [get_ports {scl1 sda1 scl2 sda2}]

# Board-ID straps on bank 35, each pulled up by 4.7k. ID3..ID0 are L14 L15 M14 M15.
set_property PACKAGE_PIN M15 [get_ports board_id0]
set_property PACKAGE_PIN M14 [get_ports board_id1]
set_property PACKAGE_PIN L15 [get_ports board_id2]
set_property PACKAGE_PIN L14 [get_ports board_id3]
set_property IOSTANDARD LVCMOS33 [get_ports {board_id0 board_id1 board_id2 board_id3}]

# K18, IO_L12N_T1_MRCC_35, net CLOCK_OUT to TP1.
set_property PACKAGE_PIN K18 [get_ports clock_out]
set_property IOSTANDARD LVCMOS33 [get_ports clock_out]
set_property DRIVE 8 [get_ports clock_out]
set_property SLEW SLOW [get_ports clock_out]

# CFGBVS is tied to 3.3 V. Do not pull unused PL pins.
set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]
set_property BITSTREAM.CONFIG.UNUSEDPIN PULLNONE [current_design]
