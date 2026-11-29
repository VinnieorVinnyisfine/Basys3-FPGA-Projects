
# =====================================================
# PROJECT 03 - BASYS 3 4-BIT ADDER / SUBTRACTOR
# FPGA: XC7A35T-1CPG236
# Top Module: adder_subtractor_4bit
# =====================================================

# A[3:0] - Switches SW0 to SW3
set_property PACKAGE_PIN V17 [get_ports {A[0]}]
set_property PACKAGE_PIN V16 [get_ports {A[1]}]
set_property PACKAGE_PIN W16 [get_ports {A[2]}]
set_property PACKAGE_PIN W17 [get_ports {A[3]}]

# B[3:0] - Switches SW4 to SW7
set_property PACKAGE_PIN W15 [get_ports {B[0]}]
set_property PACKAGE_PIN V15 [get_ports {B[1]}]
set_property PACKAGE_PIN W14 [get_ports {B[2]}]
set_property PACKAGE_PIN W13 [get_ports {B[3]}]

# Mode - Switch SW8
# 0 = Addition, 1 = Subtraction
set_property PACKAGE_PIN V2 [get_ports mode]

# Result[3:0] - LEDs LD0 to LD3
set_property PACKAGE_PIN U16 [get_ports {Result[0]}]
set_property PACKAGE_PIN E19 [get_ports {Result[1]}]
set_property PACKAGE_PIN U19 [get_ports {Result[2]}]
set_property PACKAGE_PIN V19 [get_ports {Result[3]}]

# Carry Out - LED LD4
set_property PACKAGE_PIN W18 [get_ports Cout]

# I/O Voltage Standard: 3.3V LVCMOS
set_property IOSTANDARD LVCMOS33 [get_ports {A[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports {B[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports mode]
set_property IOSTANDARD LVCMOS33 [get_ports {Result[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports Cout]
