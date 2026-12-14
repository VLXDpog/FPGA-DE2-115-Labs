// D2 - Gated (clocked) SR latch and gated D latch (level sensitive: transparent while en = 1)
`timescale 1ns/1ps
//      uses sr_latch_nand (D1)
module gated_sr_latch (input s, r, en, output q, qn);
  wire sn, rn;
  // TODO: two steering NAND gates feed the active-low NAND latch
  nand (sn, s, en);
  nand (rn, r, en);

  sr_latch_nand latch (.sn(sn), .(rn), .q(q), .qn(qn));
endmodule

module d_latch_gl (input d, en, output q, qn);
  wire dn, sn, rn;
  // TODO: s = d, r = d' so the forbidden input can never occur
  not (dn, d);
  nand (sn, d, en);
  nand (rn, dn, en)

  sr_latch_nand latch (.sn(sn), .rn(rn), .q(q), .qn(qn));
endmodule
