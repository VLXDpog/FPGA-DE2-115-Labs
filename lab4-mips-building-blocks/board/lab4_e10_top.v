`timescale 1ns/1ps
// lab4_e10_top: Experiment 10 - register file + ALU: executing R-type operations by hand
//   SW17-15 = ALUControl  SW14-10 = rd  SW9-5 = rs  SW4-0 = rt
//   KEY0 = execute R[rd] = R[rs] op R[rt]     KEY2 = load R[rd] = SW9-0 (start values)
//   HEX7-4 = R[rd][15:0]   HEX3-0 = ALU result[15:0] (the value KEY0 would write)   LEDG0 = zero
module lab4_e10_top (input CLOCK_50, input [3:0] KEY, input [17:0] SW,
           output [17:0] LEDR, output [8:0] LEDG,
           output [6:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7);
  // TODO: write the body of this top level from the comment above and Figure 15 of the manual.
  //       It must drive LEDR, LEDG and the 32-bit wire 'show' (or the name used below) for the displays.
  // ---- eight hex displays: HEX7 (left) ... HEX0 (right) show the 32-bit value show
  hex7seg h7 (.hex(show[31:28]), .seg(HEX7));  hex7seg h6 (.hex(show[27:24]), .seg(HEX6));
  hex7seg h5 (.hex(show[23:20]), .seg(HEX5));  hex7seg h4 (.hex(show[19:16]), .seg(HEX4));
  hex7seg h3 (.hex(show[15:12]), .seg(HEX3));  hex7seg h2 (.hex(show[11:8]),  .seg(HEX2));
  hex7seg h1 (.hex(show[7:4]),   .seg(HEX1));  hex7seg h0 (.hex(show[3:0]),   .seg(HEX0));
endmodule
