// C12 - 4-bit ALU (book Section 17.6), the heart of a CPU
`timescale 1ns/1ps
//       op = 00 AND, 01 OR, 10 ADD, 11 SUB ; flags: cout (carry), v (overflow, ADD/SUB), zero
//       uses addsub4_gl (B6), mux4_gl (C2); m of the adder/subtractor = op[0]
module alu4_gl (input [3:0] a, b, input [1:0] op, output [3:0] y, output cout, v, zero);
  wire [3:0] yand, yor, ysum;
  wire c_as, v_as;
  // TODO: AND and OR per bit, one addsub4_gl, one mux4_gl per result bit, flags gated with
  //       op[1], zero = NOR of y
  assign yand = a & b;
  assign yor  = a | b;

  addsub4_gl add (.a(a[3:0]), .b(b[3:0]), .m(op[0]), .s(ysum[3:0]), .c(c_as), .v(v_as));

  mux4_gl    mux1 (.d({ysum[0], ysum[0], yor[0], yand[0]}), .s(op[1:0]), .y(y[0]));
  mux4_gl    mux2 (.d({ysum[1], ysum[1], yor[1], yand[1]}), .s(op[1:0]), .y(y[1]));
  mux4_gl    mux3 (.d({ysum[2], ysum[2], yor[2], yand[2]}), .s(op[1:0]), .y(y[2]));
  mux4_gl    mux4 (.d({ysum[3], ysum[3], yor[3], yand[3]}), .s(op[1:0]), .y(y[3]));

  assign cout = op[1]   ? c_as : 1'b0;
  assign v    = op[1]   ? v_as : 1'b0;
  assign zero = ~|y;
endmodule
