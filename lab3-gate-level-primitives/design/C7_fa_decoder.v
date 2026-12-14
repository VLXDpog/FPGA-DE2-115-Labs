// C7 - Full adder from a 3:8 decoder and two OR gates (book Example 2.15: a decoder generates all minterms)
`timescale 1ns/1ps
//      s = sum m(1, 2, 4, 7), cout = sum m(3, 5, 6, 7) with the minterm index {a, b, cin}
module fa_dec_gl (input a, b, cin, output s, cout);
  wire [7:0] m;
  // TODO: dec3to8_gl (C6) with en = 1, then one 4-input OR per output
  dec3to8_gl d3t81 (.a({a, b, cin}), .en({1'b1}), .y(m));
  or(s, m[1], m[2], m[4], m[7]);
  or(cout, m[3], m[5], m[6], m[7]);
endmodule
