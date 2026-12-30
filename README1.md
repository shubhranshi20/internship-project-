# Low-power 8-bit ALU

## Design

The structural Verilog and transistor-level SPICE describe the same combinational network using CMOS NAND, NOR and inverter cells. The ripple-carry adder is shared by addition and subtraction. Arithmetic inputs are isolated when neither arithmetic operation is selected. This can reduce internal switching at the cost of extra gates. Actual power savings require measurement.

| op | Operation | Result |
|---|---|---|
| 000 | ADD | A + B |
| 001 | SUB | A - B |
| 010 | AND | A & B |
| 011 | OR | bitwise OR of A and B |
| 100 | XOR | A ^ B |
| 101 | NOT | ~A |
| 110 | SHL | A << 1 |
| 111 | SHR | A >> 1 |

Results wrap to eight bits. Carry is the ninth addition bit or the no-borrow bit for subtraction. Carry is zero for other operations. Zero indicates an all-zero result.

The optional registered wrapper models a low-phase latched clock enable. Map it to a characterized integrated clock-gating cell and apply clock-gating checks in a production flow. Its clock gating suppresses register clock transitions when disabled. Combinational inputs can still switch.

## Verification

A bit-parallel software evaluation of the generated gate netlist checked all 524,288 combinations against the arithmetic and logic specification, with zero mismatches. This checks Boolean behavior only. HDL and transistor-level simulators were unavailable in the workspace.

With a SystemVerilog simulator, compile alu8_cmos.v and tb.sv, select tb as top, and run until completion. For example, with Xcelium use `xrun -sv alu8_cmos.v tb.sv`. The exhaustive test may take time.

## Cadence and Synopsys

For transistor simulation, import cmos_cells.sp and alu8_cmos.sp into the Cadence environment or run example.sp with a compatible SPICE simulator. The example uses generic level-1 MOS models at 1.8 V. Replace them with the process design kit models for meaningful timing and energy. The example includes a supply-energy measurement using SPICE syntax that may need adaptation to the simulator dialect.

For Synopsys Design Compiler, run dc.tcl from this directory with TARGET_DB set to your standard-cell library. The script assumes library time units for its illustrative delay target. Review timing and area reports. Power reports without realistic switching activity are estimates. Back-annotate representative activity and use the appropriate power-analysis flow for comparisons.

## Physical layout

A foundry or educational PDK and a compatible standard-cell physical library are required for a meaningful full-chip layout. No routed layout or fabrication signoff was produced here. Map the design to the library, place and route it using a compatible physical implementation flow, and export GDS with the top cell named alu8. Set INPUT_GDS to that file and run Magic with the matching technology, for example `magic -dnull -noconsole -T your_tech magic_import.tcl`. The script imports, checks and saves the layout in the current directory. Confirm the imported top cell name and inspect all DRC violations. Run extraction and LVS against the mapped schematic using the PDK's documented flow. A layout alone is not fabrication.

## Power comparison

Use identical process, voltage, temperature, load and input activity for a baseline and the optimized version. Compare average supply power, energy per operation, area and worst-case delay. Include idle intervals for the clock-gated wrapper. The example is a stimulus demonstration and does not establish a measured power reduction.

