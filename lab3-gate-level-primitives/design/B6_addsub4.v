// B6 - 4-bit adder/subtractor (book Section 5.2): m = 0 -> s = a + b, m = 1 -> s = a - b = a + ~b + 1
`timescale 1ns/1ps
//      v = signed overflow = c3 ^ c4 ; uses full_adder_gl from B2
module addsub4_gl (input [3:0] a, b, input m, output [3:0] s, output cout, v);
  wire [3:0] bx;
  wire c1, c2, c3;
  // TODO: XOR each b bit with m; carry in = m; four full adders; v = XOR of the last two
  //       carries
  xor (bx[0], b[0], m);
  xor (bx[1], b[1], m);
  xor (bx[2], b[2], m);
  xor (bx[3], b[3], m);

  full_adder_gl fa1 (.a(a[0]), .b(bx[0]), .cin(m), .cout(c1), .s(s[0]));
  full_adder_gl fa2 (.a(a[1]), .b(bx[1]), .cin(c1), .cout(c2), .s(s[1]));
  full_adder_gl fa3 (.a(a[2]), .b(bx[2]), .cin(c2), .cout(c3), .s(s[2]));
  full_adder_gl fa4 (.a(a[3]), .b(bx[3]), .cin(c3), .cout(cout), .s(s[3]));

  xor (v, c3, cout);
endmodule
