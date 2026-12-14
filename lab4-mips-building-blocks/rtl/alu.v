`timescale 1ns/1ps
// alu: 32-bit ALU of the single-cycle MIPS
//   alucontrol | operation        | used by
//      000     | a AND b          | and
//      001     | a OR  b          | or (and ori in Experiment 6)
//      010     | a + b            | add, addi, lw, sw
//      110     | a - b            | sub, beq (bne)
//      111     | slt (a < b)?1:0  | slt   (signed compare)
//   zero = 1 when result == 0 (beq tests a - b == 0)
module alu (input      [31:0] a, b,
            input      [2:0]  alucontrol,
            output reg [31:0] result,
            output            zero);
  wire [31:0] bb = alucontrol[2] ? ~b : b;
  wire [31:0] sum = a + bb + alucontrol[2];
  always @(*) begin
          case(alucontrol[1:0])
              2'b00: result = a & b;
              2'b01: result = a | b;
              2'b10: result = sum;
              2'b11: result = ($signed(a) < $signed(b)) ? 32'd1 : 32'd0;
          endcase
        assign zero = (result == 32'b0);
  // TODO: one adder for add/sub (b inverted and carry-in 1 when alucontrol[2] = 1);
  //       case on alucontrol[1:0]: and, or, sum, slt (with overflow correction); zero = (result == 0)   (Experiment 8)
endmodule
end
