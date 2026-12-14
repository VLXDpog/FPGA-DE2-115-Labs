// B11 - One-digit BCD adder (book Section 8.1, addition with sum correction)
`timescale 1ns/1ps
//       binary sum z = a + b + cin; if z > 9 add 6 (0110) and set the decimal carry
//       decimal carry k = c4 + z3 z2 + z3 z1 ; uses rca4_gl (B5)
module bcd_add1_gl (input [3:0] a, b, input cin, output [3:0] s, output cout);
  wire [3:0] z;
  wire c4, t32, t31, cx;
  // TODO: first rca4_gl: z = a + b + cin; correction logic with 2 AND + one 3-input OR;
  //       second rca4_gl adds {0, cout, cout, 0}
  and U_T32(t32, z[3], z[2]);
  and U_T31(t31, z[3], z[1]);
  or  U_cout (cout, c4, t32, t31);


  rca4_gl RCA41 (.a(a), .b(b), .cin(cin),    .s(z),    .cout(c4));
  rca4_gl adds (.a(z), .b({1'b0, cout, cout, 1'b0}), .cin(1'b0), .s(s), .cout());

endmodule
