// E8 - 4-bit ring counter and 4-bit Johnson counter (book Table 2.11), q = {y1, y2, y3, y4}
`timescale 1ns/1ps
//      ring:    shift right, y1 <= y4  (reset to 1000 with the asynchronous preset)  4 states
//      Johnson: shift right, y1 <= y4' (reset to 0000)                                8 states
//      uses dff_gl (D4)
module ring4_gl (input clk, rstn, output [3:0] q);
  wire [3:0] qn;
  // TODO: y1 has prn = rstn (resets to 1), y2..y4 have clrn = rstn (reset to 0); d of y1 =
  //       y4

endmodule

module johnson4_gl (input clk, rstn, output [3:0] q);
  wire [3:0] qn;
  // TODO: the same shift chain, but d of y1 = y4' (qn of the last stage); all four reset to
  //       0

endmodule

module ring_johnson_top (input clk, rstn, output [3:0] q_ring, q_john);
  ring4_gl    u1 (.clk(clk), .rstn(rstn), .q(q_ring));
  johnson4_gl u2 (.clk(clk), .rstn(rstn), .q(q_john));
endmodule
