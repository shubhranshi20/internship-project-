# Set FPGA_PART to your board's exact device part before running Vivado.
if {![info exists env(FPGA_PART)]} { error "Set FPGA_PART to the board device part" }
create_project smart_lock_build ./smart_lock_build -part $env(FPGA_PART) -force
set src [file dirname [file normalize [info script]]]
foreach f {lock_core.vhd keypad_scan.vhd seven_segment.vhd smart_lock_top.vhd} {
  add_files [file join $src $f]
  set_property file_type {VHDL 2008} [get_files [file join $src $f]]
}
set_property top smart_lock_top [current_fileset]
if {![info exists env(BOARD_XDC)]} { error "Set BOARD_XDC to a board-specific constraints file" }
add_files -fileset constrs_1 $env(BOARD_XDC)
launch_runs synth_1
wait_on_run synth_1
launch_runs impl_1 -to_step write_bitstream
wait_on_run impl_1
