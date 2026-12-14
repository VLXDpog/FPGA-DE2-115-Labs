// D5 - JK flip-flop and T flip-flop built from dff_gl (D4) plus gates
`timescale 1ns/1ps
//      JK: Q+ = J Q' + K' Q (book Equation 2.17)     T: Q+ = T ^ Q
module jkff_gl (input j, k, clk, clrn, output q, qn);
  wire kn, t1, t2, d;
  // TODO: NOT, two AND, one OR form d; then one dff_gl with prn tied to 1
  not (kn, k);

  and (t1, j, qn);
  and (t2, kn, q);
  or (d, t1, t2);

  dff_gl dff (.d(d), .clk(clk), .clrn(clrn), ,prn(1'b1), .q(q), .qn(qn));
endmodule

module tff_gl (input t, clk, clrn, output q, qn);
  wire d;
  // TODO: one XOR and one dff_gl
  xor (d, t, q);

   dff_gl dff (.d(d), .clk(clk), .clrn(clrn), ,prn(1'b1), .q(q), .qn(qn));
endmodule
