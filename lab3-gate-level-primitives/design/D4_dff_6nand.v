// D4 - Edge-triggered D flip-flop with six NAND gates and asynchronous active-low preset / clear
`timescale 1ns/1ps
//      (the classic 7474 circuit: three SR latches).  This is THE storage element of Parts D - G:
//      every register, counter and state machine that follows is built from dff_gl.
module dff_gl (input d, clk, clrn, prn, output q, qn);
  wire n1, n2, n3, n4;
  // TODO: n1 = NAND(prn, n4, n2); n2 = NAND(clrn, n1, clk); n3 = NAND(n2, clk, n4); n4 =
  //       NAND(clrn, n3, d);

  nand (n1, prn, n4, n2);
  nand (n2, clrn, n1, clk);
  nand (n3, n2, clk, n4);
  nand (n4, clrn, n3, d);

  nand (q, n1, n3);
  nand (qn, n2, n4);
endmodule
