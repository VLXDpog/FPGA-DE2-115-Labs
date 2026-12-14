`timescale 1ns/1ps
// adder: 32-bit adder without carry (PC + 4, branch target)
module adder (input  [31:0] a, b,
              output [31:0] y);
  // TODO: assign y = a + b;   (Experiment 2)
  assign y = a + b;
endmodule
