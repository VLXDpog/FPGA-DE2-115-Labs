// B3 - Full adder with nine 2-input NAND gates
`timescale 1ns/1ps
module fa_nand9 (input a, b, cin, output s, cout);
  wire n1, n2, n3, x, n4, n5, n6;
  // TODO: first 4 NANDs: x = a ^ b (keep n1 = (ab)'); next 4 NANDs: s = x ^ cin (keep n4 =
  //       (x cin)'); cout = NAND(n1, n4)
  nand (n1, a, b);
  nand (n2, a, n1);
  nand (n3, b, n1);
  nand (x, n2, n3);

  nand (n4, x, cin);
  nand (n5, x, n4);
  nand (n6, cin, n4);
  nand (s, n5, n6);

  nand (cout, n4, n1);

endmodule
