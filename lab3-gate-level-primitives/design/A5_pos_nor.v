// A5 - Product of sums with NOR gates only (book Example 3.1)
`timescale 1ns/1ps
//      z1 = (x1 + x2')(x2 + x3 + x4')(x1' + x3' + x4)
module pos_nor (input x1, x2, x3, x4, output z1);
  wire x1n, x2n, x3n, x4n, s1, s2, s3;
  // TODO: inverters from NOR, one NOR per sum term (gives the complement), one 3-input NOR
  //       for the product
  nor (x1n, x1, x1);
  nor (x2n, x2, x2);
  nor (x3n, x3, x3);
  nor (x4n, x4, x4);

  nor (s1, x1, x2n);
  nor (s2, x2, x3, x4n);
  nor (s3, x1n, x3n, x4);

  nor (z1, s1, s2, s3);

endmodule
