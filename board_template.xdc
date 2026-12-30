# Replace placeholders with values from your board manual.
# Uncomment and repeat for every signal bit. These are not real pin assignments.
# set_property PACKAGE_PIN <CLOCK_PIN> [get_ports clk]
# set_property IOSTANDARD LVCMOS33 [get_ports clk]
# create_clock -name board_clk -period 20.000 [get_ports clk]
# set_property PACKAGE_PIN <RESET_PIN> [get_ports master_reset]
# set_property IOSTANDARD LVCMOS33 [get_ports master_reset]
# set_property PACKAGE_PIN <ROW0_PIN> [get_ports {keypad_rows[0]}]
# set_property PACKAGE_PIN <COL0_PIN> [get_ports {keypad_cols[0]}]
# set_property PULLUP true [get_ports {keypad_cols[0]}]
# set_property PACKAGE_PIN <SEG_A_PIN> [get_ports {seg[6]}]
# set_property PACKAGE_PIN <DIGIT0_PIN> [get_ports {an[0]}]
# set_property PACKAGE_PIN <UNLOCK_LED_PIN> [get_ports unlock_led]
# set_property PACKAGE_PIN <ALARM_LED_PIN> [get_ports alarm_led]
# Apply the board's correct I/O standard to all ports.
