// E3 - 4-bit universal shift register (like the 74194), uses mux4_gl (C2) and dff_gl (D4)
`timescale 1ns/1ps
//      mode = 00 hold, 01 shift right (q <= {sr_in, q[3:1]}), 10 shift left (q <= {q[2:0], sl_in}), 11 load din
module ushift4_gl (input [3:0] din, input [1:0] mode, input sr_in, sl_in, clk, clrn, output [3:0] q);
  wire [3:0] d, qn;
  // TODO: per bit a mux4_gl with inputs {din[i], left neighbour, right neighbour, q[i]},
  //       then a dff_gl
  mux4_gl mux41 (.d({din[0], sl_in, q[1], q[0]}), .s(mode), .y(d[0]));
  dff_gl  dff1  (.d(d[0]),   .clk(clk), .clrn(clrn), .prn(1'b1), .q(q[0]), .qn(qn[0]));

  mux4_gl mux42 (.d({din[1], q[0], q[2], q[1]}), .s(mode), .y(d[1]));
  dff_gl  dff2  (.d(d[1]),   .clk(clk), .clrn(clrn), .prn(1'b1), .q(q[1]), .qn(qn[1]));

  mux4_gl mux43 (.d({din[2], q[1], q[3], q[2]}), .s(mode), .y(d[2]));
  dff_gl  dff3  (.d(d[2]),   .clk(clk), .clrn(clrn), .prn(1'b1), .q(q[2]), .qn(qn[2]));

  mux4_gl mux44 (.d({din[3], q[2], sr_in, q[3]}), .s(mode), .y(d[3]));
  dff_gl  dff4  (.d(d[3]),   .clk(clk), .clrn(clrn), .prn(1'b1), .q(q[3]), .qn(qn[3]));
endmodule
