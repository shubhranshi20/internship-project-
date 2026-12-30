# VHDL-2008. Run from this directory with GHDL installed.
$ErrorActionPreference = 'Stop'
ghdl -a --std=08 lock_core.vhd keypad_scan.vhd seven_segment.vhd smart_lock_top.vhd tb_lock_core.vhd tb_keypad_scan.vhd
if ($LASTEXITCODE -ne 0) { throw 'Analysis failed' }
foreach ($test in @('tb_lock_core','tb_keypad_scan')) {
  ghdl -e --std=08 $test
  if ($LASTEXITCODE -ne 0) { throw "Elaboration failed: $test" }
  ghdl -r --std=08 $test --assert-level=error
  if ($LASTEXITCODE -ne 0) { throw "Simulation failed: $test" }
}
