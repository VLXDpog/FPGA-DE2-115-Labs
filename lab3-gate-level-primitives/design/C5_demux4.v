// C5 - 1:4 demultiplexer: the input d is routed to output y[s]; the other outputs are 0
`timescale 1ns/1ps
module demux4_gl (input d, input [1:0] s, output [3:0] y);
  wire s0n, s1n;
  // TODO: two inverters and four 3-input AND gates
  not (s0n, s[0]);
  not (s1n, s[1]);
  and (y[0], s1n, s0n, d);
  and (y[1], s1n, s[0], d);
  and (y[2], s[1], s0n, d);
  and (y[3], s[1], s[0], d);
endmodule
