// B12 - 4-bit incrementer (half-adder chain) and two's complement negator (invert, then increment)
`timescale 1ns/1ps
module inc4_gl (input [3:0] a, output [3:0] y, output cout);
  wire c1, c2, c3;
  // TODO: four half_adder_gl: the first adds 1 (constant 1'b1), each next one adds the
  //       previous carry
  half_adder_gl HA1 (.a(1'b1), .b(a[0]), .s(y[0]), .cout(c1));
  half_adder_gl HA2 (.a(c1)  , .b(a[1]), .s(y[1]), .cout(c2));
  half_adder_gl HA3 (.a(c2)  , .b(a[2]), .s(y[2]), .cout(c3));
  half_adder_gl HA4 (.a(c3)  , .b(a[3]), .s(y[3]), .cout(cout));
endmodule

module neg4_gl (input [3:0] a, output [3:0] y);
  wire [3:0] an;
  wire c;
  // TODO: four NOT gates, then inc4_gl
  not (an[0], a[0]);
  not (an[1], a[1]);
  not (an[2], a[2]);
  not (an[3], a[3]);

  inc4_gl IN (.a(an), .y(y), .cout(c));
endmodule

module incneg_top (input [3:0] a, output [3:0] inc, neg, output cout);
  inc4_gl u1 (.a(a), .y(inc), .cout(cout));
  neg4_gl u2 (.a(a), .y(neg));
endmodule
