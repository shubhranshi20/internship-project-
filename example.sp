* Example transient test: ADD 0x35 + 0x19 = 0x4e
.include cmos_cells.sp
.include alu8_cmos.sp
VDD vdd 0 1.8
VOP0 op0 0 0
VOP1 op1 0 0
VOP2 op2 0 0
VA0 a0 0 1.8
VA1 a1 0 0
VA2 a2 0 1.8
VA3 a3 0 0
VA4 a4 0 1.8
VA5 a5 0 1.8
VA6 a6 0 0
VA7 a7 0 0
VB0 b0 0 PULSE(0 1.8 1n 50p 50p 4n 10n)
VB1 b1 0 0
VB2 b2 0 0
VB3 b3 0 PULSE(0 1.8 1n 50p 50p 4n 10n)
VB4 b4 0 PULSE(0 1.8 1n 50p 50p 4n 10n)
VB5 b5 0 0
VB6 b6 0 0
VB7 b7 0 0
Xalu a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 op0 op1 op2 y0 y1 y2 y3 y4 y5 y6 y7 carry zero vdd 0 alu8
.tran 10p 10n
.measure tran supply_charge INTEG i(VDD) FROM=0 TO=10n
.measure tran supply_energy PARAM='-1.8*supply_charge'
.end


