// C11 - 4-bit logical left barrel shifter (book Section 17.5): y = a << sh, sh = 0..3
`timescale 1ns/1ps
//       stage 1 shifts by 1 when sh[0] = 1, stage 2 shifts by 2 when sh[1] = 1; uses mux2_gl (C1)
module shl4_gl (input [3:0] a, input [1:0] sh, output [3:0] y);
  wire [3:0] t;
  // TODO: stage 1: t[i] = sh[0] ? a[i-1] : a[i] (0 enters bit 0); stage 2: y[i] = sh[1] ?
  //       t[i-2] : t[i]
  assign t[3] = sh[0] ? a[2] : a[3];
  assign t[2] = sh[0] ? a[1] : a[2];
  assign t[1] = sh[0] ? a[0] : a[1];
  assign t[0] = sh[0] ? 1'b0 : a[0];

  assign y[3] = sh[1] ? t[1] : t[3];
  assign y[2] = sh[1] ? t[0] : t[2];
  assign y[1] = sh[1] ? 1'b0 : t[1];
  assign y[0] = sh[1] ? 1'b0 : t[0];
endmodule
