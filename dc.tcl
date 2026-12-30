# Run with a licensed Synopsys Design Compiler installation and a target .db.
# Set TARGET_DB to the absolute path of the standard-cell library.
if {![info exists env(TARGET_DB)]} { error "Set TARGET_DB to a standard-cell .db file" }
set target_library [list $env(TARGET_DB)]
set link_library [concat "*" $target_library]
read_verilog alu8_cmos.v
current_design alu8
link
# Combinational block. Set budgets in units of the chosen library.
if {![info exists env(OUTPUT_DIR)]} { set env(OUTPUT_DIR) dc_results }
file mkdir $env(OUTPUT_DIR)
set_max_delay 10 -from [all_inputs] -to [all_outputs]
compile
redirect -file $env(OUTPUT_DIR)/area.rpt { report_area }
redirect -file $env(OUTPUT_DIR)/timing.rpt { report_timing }
redirect -file $env(OUTPUT_DIR)/power.rpt { report_power }
write -format verilog -hierarchy -output $env(OUTPUT_DIR)/alu8_mapped.v
write_sdc $env(OUTPUT_DIR)/alu8.sdc
quit
