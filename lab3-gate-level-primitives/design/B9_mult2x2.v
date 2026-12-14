// B9 - 2 x 2 unsigned array multiplier: 4 AND gates (partial products) and 2 half adders
`timescale 1ns/1ps
//      p = a * b, p is 4 bits
module mult2x2_gl (input [1:0] a, b, output [3:0] p);
  wire pp00, pp01, pp10, pp11, c1;
  // TODO: partial products pp_ij = a_i b_j; p0 = pp00; HA(pp10, pp01) -> p1, c1; HA(pp11,
  //       c1) -> p2, p3
  and(pp00, a[0], b[0]);
  and(pp01, a[0], b[1]);
  and(pp10, a[1], b[0]);
  and(pp11, a[1], b[1]);

  assign p[0] = pp00;
  Half_adder_gl HA1 (.a(pp10), .b(pp01), .s(p[1]), .cout(c1));
  Half_adder_gl HA2 (.a(pp11), .b(c1),   .s(p[2]), .cout(p[3]));
endmodule
