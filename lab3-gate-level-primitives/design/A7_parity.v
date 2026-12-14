// A7 - Even parity generator (4 data bits) and parity checker (4 data bits + parity bit)
`timescale 1ns/1ps
//      p = d3 ^ d2 ^ d1 ^ d0  makes the number of 1s in {d, p} even.
//      err = d3 ^ d2 ^ d1 ^ d0 ^ p  is 1 when a single bit was flipped.
module parity_gen4 (input [3:0] d, output p);
  wire x01, x23;
  // TODO: XOR tree: two XOR gates in the first level, one in the second
  xor (x01, d[0], d[1]);
  xor (x23, d[2], d[3]);

  xor (p  , x01 , x23 );
endmodule

module parity_chk4 (input [3:0] d, input p, output err);
  wire pg;
  // TODO: reuse parity_gen4, then one more XOR with the received parity bit
  parity_gen4 aa (.d(d), .p(pg));
  xor(err, pg, p);

endmodule

module parity_top (input [3:0] d, input p_in, output p_gen, err);
  parity_gen4 ug (.d(d), .p(p_gen));
  parity_chk4 uc (.d(d), .p(p_in), .err(err));
endmodule
