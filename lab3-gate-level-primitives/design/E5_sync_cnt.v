// E5 - 4-bit synchronous up counter with enable and terminal count, built from T flip-flops (D5)
`timescale 1ns/1ps
//      t0 = en, t1 = en q0, t2 = en q0 q1, t3 = en q0 q1 q2, tc = en q0 q1 q2 q3
module sync_cnt4_gl (input en, clk, clrn, output [3:0] q, output tc);
  wire t1, t2, t3;
  wire [3:0] qn;
  // TODO: AND chain for the toggle inputs; four tff_gl share the clock
assign t0 = en;
assign t1 = en & q[0];
assign t2 = en & q[0] & q[1];
assign t3 = en & q[0] & q[1] & q[2];
assign tc = en & q[0] & q[1] & q[2] & q[3];

tff_gl tff1 (.t(t0), .clk(clk), .clrn(clrn), .prn(1'b1), .q(q[0]), .qn(qn[0]));
tff_gl tff2 (.t(t1), .clk(clk), .clrn(clrn), .prn(1'b1), .q(q[1]), .qn(qn[1]));
tff_gl tff3 (.t(t2), .clk(clk), .clrn(clrn), .prn(1'b1), .q(q[2]), .qn(qn[2]));
tff_gl tff4 (.t(t3), .clk(clk), .clrn(clrn), .prn(1'b1), .q(q[3]), .qn(qn[3]));
endmodule
