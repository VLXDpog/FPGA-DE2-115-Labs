// B10 - 4 x 4 unsigned array multiplier (book Section 6.4): 16 AND gates and three rows of 4-bit adders
`timescale 1ns/1ps
//       row j adds partial product j (a & b_j) to the shifted running sum; uses rca4_gl (B5)
module mult4x4_gl (input [3:0] a, b, output [7:0] p);
  wire [3:0] pp0, pp1, pp2, pp3;     // pp_j[i] = a[i] & b[j]
  wire [3:0] s1, s2, s3;
  wire c1, c2, c3;
  // TODO: 16 AND gates; p0 = pp0[0]; row 1 adds pp1 to {0, pp0[3:1]}; row 2 adds pp2 to
  //       {c1, s1[3:1]}; row 3 adds pp3 to {c2, s2[3:1]}
  and u_pp0[3:0] (pp0, a, {4{b[0]}});
  and u_pp1[3:0] (pp1, a, {4{b[1]}});
  and u_pp2[3:0] (pp2, a, {4{b[2]}});
  and u_pp3[3:0] (pp3, a, {4{b[3]}});

  assign p[0] = pp0[0];

rca4_gl ADD1 (
  .a(pp1), .b({1'b0, pp0[3:1]}),
  .s(s1), .cout(c1)
);
assign p[1] = s1[0];

rca4_gl ADD2 (
  .a(pp2), .b({c1, s1[3:1]}),
  .s(s2), .cout(c2)
);
assign p[2] = s2[0];

rca4_gl ADD3 (
  .a(pp3), .b({c2, s2[3:1]}),
  .s(s3), .cout(c3)
);
assign p[3] = s3[0];
assign p[7:4] = {c3, s3[3:1]};
  
endmodule
