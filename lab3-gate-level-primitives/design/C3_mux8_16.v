// C3 - 8:1 multiplexer from two 4:1 + one 2:1, and 16:1 multiplexer from five 4:1 (Lab 1 Experiment 7)
`timescale 1ns/1ps
//      uses mux4_gl (C2) and mux2_gl (C1)
module mux8_gl (input [7:0] d, input [2:0] s, output y);
  wire ylo, yhi;
  // TODO: two mux4_gl select with s[1:0]; mux2_gl selects between them with s[2]
  mux4_gl mux41 (.d(d[3:0]), .s(s[1:0]), .y(ylo));
  mux4_gl mux42 (.d(d[7:4]), .s(s[1:0]), .y(yhi));
  mux2_gl mux23 (.i0(ylo), .i1(yhi), .s(s[2]), .y(y));
endmodule

module mux16_gl (input [15:0] d, input [3:0] s, output y);
  wire [3:0] w;
  // TODO: four mux4_gl on the data with s[1:0], a fifth mux4_gl on their outputs with
  //       s[3:2]
  mux4_gl mux_lo1 (.d(d[3:0]),   .s(s[1:0]), .y(w[0]));
  mux4_gl mux_lo2 (.d(d[7:4]),   .s(s[1:0]), .y(w[1]));
  mux4_gl mux_lo3 (.d(d[11:8]),  .s(s[1:0]), .y(w[2]));
  mux4_gl mux_lo4 (.d(d[15:12]), .s(s[1:0]), .y(w[3]));
  mux4_gl mux_hi  (.d(w[3:0]), .s(s[3:2]), .y(y));
endmodule
