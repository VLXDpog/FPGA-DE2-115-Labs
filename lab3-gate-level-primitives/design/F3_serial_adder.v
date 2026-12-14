// F3 - Serial adder (book Section 4.6): one full adder plus a D flip-flop that remembers the carry
`timescale 1ns/1ps
//      the operands arrive one bit per clock, LSB first; s is valid before each rising edge
//      uses full_adder_gl (B2) and dff_gl (D4); clrn clears the carry before a new addition
module serial_adder_gl (input a, b, clk, clrn, output s, cout_q);
  wire c, cn;
  wire cnext;
  // TODO: full adder with cin = stored carry c; dff_gl stores cnext; cout_q shows the
  //       stored carry
  full_adder_gl fa1 (.a(a), .b(b), .cin(cout_q), .y(s), .cout(cnext));
  dff_gl        dff (.d(cnext), .clk(clk), .clrn(clrn), .prn(1'b1), .q(cout_q), .qn());
endmodule
