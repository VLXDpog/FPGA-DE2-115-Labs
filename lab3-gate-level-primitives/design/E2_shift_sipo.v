// E2 - 4-bit serial-in parallel-out shift register (book Section 17.8): q <= {q[2:0], sin}, sout = q[3]
`timescale 1ns/1ps
//      uses dff_gl (D4)
module sipo4_gl (input sin, clk, clrn, output [3:0] q, output sout);
  wire [3:0] qn;
  // TODO: a chain of four dff_gl: sin -> q[0] -> q[1] -> q[2] -> q[3]
  dff_gl dff1 (.d(sin),  .clk(clk), .clrn(clrn), .q(q[0]), .qn(qn[0]));
  dff_gl dff2 (.d(q[0]), .clk(clk), .clrn(clrn), .q(q[1]), .qn(qn[1]));
  dff_gl dff3 (.d(q[1]), .clk(clk), .clrn(clrn), .q(q[2]), .qn(qn[2]));
  dff_gl dff4 (.d(q[2]), .clk(clk), .clrn(clrn), .q(q[3]), .qn(qn[3]));
  assign sout = q[3];
endmodule
