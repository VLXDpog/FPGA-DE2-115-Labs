// B1 - Half adder with 2-input NAND gates only (5 gates)
`timescale 1ns/1ps
//      s = a ^ b, c = a & b
module ha_nand (input a, b, output s, c);
  wire n1, n2, n3;
  // TODO: n1 = (ab)'; the XOR is NAND(NAND(a,n1), NAND(b,n1)); the carry is NAND(n1,n1)
  nand (n1, a, b);
  nand (n2, a, n1);
  nand (n3, b, n1);

  nand (s, n2, n3);

  nand (c, n1, n1);
endmodule
