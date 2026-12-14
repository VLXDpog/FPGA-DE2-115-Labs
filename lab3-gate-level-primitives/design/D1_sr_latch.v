// D1 - SR latches built from cross-coupled gates (book Figure 2.27). Every gate has a 1 ns delay (#1)
`timescale 1ns/1ps
//      (a) NOR latch, active-high s and r      (b) NAND latch, active-low sn and rn
//      s = r = 1 (NOR) or sn = rn = 0 (NAND) is the forbidden input: q = qn
module sr_latch_nor (input s, r, output q, qn);
  // TODO: two cross-coupled NOR gates: q = NOR(r, qn), qn = NOR(s, q)
  nor #1 (q,  r, qn);
  nor #1 (qn, s, q );
endmodule

module sr_latch_nand (input sn, rn, output q, qn);
  // TODO: two cross-coupled NAND gates: q = NAND(sn, qn), qn = NAND(rn, q)
  nand #1 (q,  sn, qn);
  nand #1 (qn, rn, q );
endmodule
