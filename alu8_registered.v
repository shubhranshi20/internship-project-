`timescale 1ns/1ps
// Behavioral integrated clock-gate model for simulation.
// Map to a characterized ICG cell in implementation.
module alu8_registered(input clk, input enable, input [7:0] a,b,
 input [2:0] op, output reg [7:0] y, output reg carry,zero);
 wire [7:0] comb_y;
 wire comb_c,comb_z;
 reg en_latched;
 always @* if (!clk) en_latched = enable;
 wire gated_clk = clk & en_latched;
 alu8 core(a,b,op,comb_y,comb_c,comb_z);
 always @(posedge gated_clk) begin
   y <= comb_y;
   carry <= comb_c;
   zero <= comb_z;
 end
endmodule
