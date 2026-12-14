// C6 - Decoders with enable: 2:4, 3:8 (book Example 3.3, Table 2.7) and 4:16 built from two 3:8
`timescale 1ns/1ps
module dec2to4_gl (input [1:0] a, input en, output [3:0] y);
  wire a0n, a1n;
  // TODO: each output is one minterm ANDed with en
  not (a0n, a[0]);
  not (a1n, a[1]);

  and (y[0], en, a0n, a1n);
  and (y[1], en, a[0], a1n);
  and (y[2], en, a0n, a[1]);
  and (y[3], en, a[0], a[1]);
endmodule

module dec3to8_gl (input [2:0] a, input en, output [7:0] y);
  wire [2:0] an;
  // TODO: three inverters and eight 4-input AND gates (three address literals and en)
  not (an[0], a[0]);
  not (an[1], a[1]);
  not (an[2], a[2]);

  and (y[0], en, an[0], an[1], an[2]);
  and (y[1], en, a[0],  an[1], an[2]);
  and (y[2], en, an[0], a[1] , an[2]);
  and (y[3], en, a[0],  an[1], an[2]);
  and (y[4], en, an[0], an[1],  a[2]);
  and (y[5], en, a[0],  an[1],  a[2]);
  and (y[6], en, an[0],  a[1],  a[2]);
  and (y[7], en, a[0],   a[1],  a[2]);
endmodule

module dec4to16_gl (input [3:0] a, input en, output [15:0] y);
  wire a3n, en_lo, en_hi;
  // TODO: a[3] chooses which 3:8 decoder is enabled: en_lo = en & ~a[3], en_hi = en & a[3]
  not (a3n, a[3]);

  assign en_lo = en & a3n;
  assign en_hi = en & a[3];

  dec3to8_gl d3t81 (.y(y[7:0]),  .a(a[2:0]), .en(en_lo));
  dec3to8_gl d3t82 (.y(y[15:8]), .a(a[2:0]), .en(en_hi));
  
endmodule
