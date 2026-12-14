// B4 - Half subtractor and full subtractor (difference d = a - b - bin, borrow out bout)
`timescale 1ns/1ps
//      half: d = a ^ b,        bout = a'b
//      full: d = a ^ b ^ bin,  bout = a'b + a'bin + b bin
module half_sub_gl (input a, b, output d, bout);
  wire an;
  // TODO: XOR for d; NOT and AND for the borrow
  xor (d, a, b);

  not (an, a);
  and (bout, an, b);
endmodule

module full_sub_gl (input a, b, bin, output d, bout);
  wire d1, b1, b2;
  // TODO: two half subtractors and an OR gate (same structure as the full adder of B2)
  half_sub_gl hs1 (.a(a),  .b(b),   .d(d1), .bout(b1));
  half_sub_gl hs2 (.a(d1), .b(bin), .d(d),  .bout(b2));

  or (bout, b1, b2);


endmodule

module sub_top (input a, b, bin, output hd, hb, fd, fb);
  half_sub_gl u1 (.a(a), .b(b), .d(hd), .bout(hb));
  full_sub_gl u2 (.a(a), .b(b), .bin(bin), .d(fd), .bout(fb));
endmodule
