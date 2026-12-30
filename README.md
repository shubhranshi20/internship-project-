# Smart Digital Lock System Using VHDL

## Project behavior

This FPGA teaching design scans a 4x4 matrix keypad and drives a four-digit, common-anode seven-segment display.

- Default PIN is 1234.
- Press * to clear an incomplete entry.
- Four key presses submit automatically. Other keys count as incorrect digits.
- A correct PIN unlocks for approximately 5 seconds.
- Three consecutive incorrect submissions trigger a 30-second lockout and alarm LED.
- Master reset clears entry, unlock state and lockout. It is an active-high physical input.
- The display shows the number of entered digits, OPEN during unlock, or Err during lockout.

This is a demonstration design. A physical master reset bypasses lockout, and the PIN is compiled into the FPGA. Do not use it as a production access-control system.

## Files

| File | Purpose |
|---|---|
| lock_core.vhd | Lock state machine and attempt handling |
| keypad_scan.vhd | Matrix scanning, synchronization and debounce |
| seven_segment.vhd | Four-digit multiplexed display |
| smart_lock_top.vhd | FPGA top level and millisecond timing |
| tb_lock_core.vhd | Controller testbench |
| tb_keypad_scan.vhd | Scanner testbench |
| simulate.ps1 | GHDL simulation runner |
| vivado_build.tcl | Vivado build script |
| board_template.xdc | Constraint template |

## Hardware wiring

The keypad assumes rows and columns ordered as follows.

| Row | Col 0 | Col 1 | Col 2 | Col 3 |
|---|---|---|---|---|
| 0 | 1 | 2 | 3 | A |
| 1 | 4 | 5 | 6 | B |
| 2 | 7 | 8 | 9 | C |
| 3 | * | 0 | # | D |

Rows are active low. Columns require pull-ups and read low when pressed. Check voltage compatibility and use suitable external pull-ups if the board lacks them. Matrix keypads without diodes can exhibit ghosting with multiple keys. The scanner rejects frames with multiple detected keys.

The display outputs seg(6 downto 0) correspond to a,b,c,d,e,f,g. Both segment and digit enables are active low. Adapt polarity and digit order for your board. Use appropriate current limiting and digit drivers for external displays. The default clock is 50 MHz. Set CLK_HZ to the actual board frequency, a multiple of 1000 and at least 4000.

## Simulation

Use GHDL with VHDL-2008 support. From this directory run:

    .\simulate.ps1

The testbenches cover correct and incorrect PINs, timeouts, lockout, clear, reset, key holding and release. These files were authored without an installed VHDL simulator, so simulation has not been run here.

## FPGA deployment

1. Identify the FPGA device, clock frequency and pin assignments from the board manual.
2. Copy board_template.xdc to a board-specific XDC and fill in all pin assignments. Uncomment and replace placeholders. Set the clock period to match CLK_HZ.
3. Add the four design VHDL files as VHDL-2008 sources in Vivado. Set smart_lock_top as top and set its CLK_HZ generic to the board frequency.
4. Run synthesis, implementation and bitstream generation. Review timing and I/O reports.
5. Program the board with its supported programmer and test the keypad, display and LEDs.

The optional vivado_build.tcl assumes the default 50 MHz generic. Set environment variables FPGA_PART and BOARD_XDC to the exact part and absolute XDC path, then run:

    vivado -mode batch -source vivado_build.tcl

For another clock frequency, set the generic in the Vivado project or add the following before launch_runs in the script:

    set_property generic {CLK_HZ=100000000} [current_fileset]

The example value is 100 MHz. Use the actual board frequency. The script does not program hardware. No board-specific bitstream has been generated.
