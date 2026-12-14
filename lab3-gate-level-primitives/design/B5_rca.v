// B5 - 4-bit ripple-carry adder (Lab 1 Experiment 4) and 8-bit adder from two 4-bit adders
`timescale 1ns/1ps
//      uses full_adder_gl from B2
module rca4_gl (input [3:0] a, b, input cin, output [3:0] s, output cout);
  wire c1, c2, c3;
  // TODO: four full_adder_gl instances; the carry out of each stage is the carry in of the
  //       next
  full_adder_gl fa1 (.a(a[0]), .b(b[0]), .cin(cin), .cout(c1), .s(s[0]));
  full_adder_gl fa2 (.a(a[1]), .b(b[1]), .cin(c1),  .cout(c2), .s(s[1]));
  full_adder_gl fa3 (.a(a[2]), .b(b[2]), .cin(c2), .cout(c3), .s(s[2]));
  full_adder_gl fa4 (.a(a[3]), .b(b[3]), .cin(c3), .cout(cout), .s(s[3]));
endmodule

module rca8_gl (input [7:0] a, b, input cin, output [7:0] s, output cout);
  wire c4;
  // TODO: two rca4_gl instances: low nibble and high nibble
  rca4_gl  rca41 (.a(a[3:0]), .b(b[3:0]), .cin(cin), .cout(c4), .s(s[3:0]));
  rca4_gl  rca42 (.a(a[7:4]), .b(b[7:4]), .cin(c4),  .cout(cout),.s(s[7:4]));

endmodule
