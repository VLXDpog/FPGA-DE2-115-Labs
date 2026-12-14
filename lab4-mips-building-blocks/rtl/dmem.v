`timescale 1ns/1ps
// dmem: data memory, 64 words; read is combinational, write on the clock edge
//   a2/rd2: second read port, used only by the board display (debug)
module dmem (input         clk, we,
             input  [31:0] a, wd,
             output [31:0] rd,
             input  [5:0]  a2,
             output [31:0] rd2);
      reg [31:0] RAM [63:0];
      integer i;
      initial begin
      for(i = 0; i < 64; i = i + 1)
          RAM[i] = 32'b0;
          end
    always @(posedge clk) begin
          if(we)
          RAM[a[7:2]] <= wd;
          end
      assign rd = RAM[a[7:2]];
      assign rd2 = RAM[a2];
  // TODO: 64 x 32 array cleared in an initial loop; rd = RAM[a[7:2]]; rd2 = RAM[a2];
  //       on posedge clk: if (we) RAM[a[7:2]] <= wd   (Experiment 9)
endmodule
