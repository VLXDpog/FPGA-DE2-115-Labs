// E11 - 4-bit linear-feedback shift register (polynomial x^4 + x^3 + 1): q <= {q[2:0], q[3] ^ q[2]}
`timescale 1ns/1ps
//       15 states (every value except 0000); reset loads the seed 0001 with the asynchronous preset
//       uses dff_gl (D4)
module lfsr4_gl (input clk, rstn, output [3:0] q);
  wire [3:0] qn;
  wire fb;
  // TODO: one XOR for the feedback; q[0] uses prn = rstn (seed bit 1), q[3:1] use clrn =
  //       rstn
  xor (fb, q[3], q[0]);
  dff_gl dff0 (.d(fb),   .clk(clk), .clrn(1'b1), .prn(rstn), .q(q[0]), .qn(qn[0]));
  dff_gl dff1 (.d(q[0]), .clk(clk), .clrn(rstn), .prn(1'b1), .q(q[1]), .qn(qn[1]));
  dff_gl dff2 (.d(q[1]), .clk(clk), .clrn(rstn), .prn(1'b1), .q(q[2]), .qn(qn[2]));
  dff_gl dff3 (.d(q[2]), .clk(clk), .clrn(rstn), .prn(1'b1), .q(q[3]), .qn(qn[3]));
endmodule
