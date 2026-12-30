`timescale 1ns/1ps
module tb;
  reg [7:0] a,b;
  reg [2:0] op;
  wire [7:0] y;
  wire carry,zero;
  reg [8:0] expected;
  integer i,j,k,errors;
  alu8 dut(a,b,op,y,carry,zero);
  initial begin
    errors=0;
    for(k=0;k<8;k=k+1)
      for(i=0;i<256;i=i+1)
        for(j=0;j<256;j=j+1) begin
          a=i; b=j; op=k;
          expected=0;
          case(k)
            0: expected={1'b0,a}+{1'b0,b};
            1: expected={1'b0,a}+{1'b0,~b}+9'd1;
            2: expected={1'b0,(a & b)};
            3: expected={1'b0,(a | b)};
            4: expected={1'b0,(a ^ b)};
            5: expected={1'b0,~a};
            6: expected={1'b0,(a << 1)};
            7: expected={1'b0,(a >> 1)};
          endcase
          #1;
          if ({carry,y} !== expected || zero !== (expected[7:0]==0)) begin
            errors=errors+1;
            if(errors<10) $display("FAIL op=%d a=%h b=%h got=%h expected=%h",op,a,b,{carry,y},expected);
          end
        end
    if(errors) $fatal(1,"%0d failures",errors);
    $display("PASS: 524288 vectors");
    $finish;
  end
endmodule
