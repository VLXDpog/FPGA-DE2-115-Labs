// ============================================================================
//  DSD Lab 2 - Experiment 1 : Hex-to-7-segment decoder and multi-digit display
//  Board : Terasic DE2-115 (Cyclone IV E EP4CE115F29C7)
// ============================================================================

module hex7seg (input [3:0] hex, output reg [6:0] seg);
  always @(*) begin
    case (hex)                  //       gfedcba
      4'h0:    seg = 7'b1000000; // 0
      4'h1:    seg = 7'b1111001; // 1
      4'h2:    seg = 7'b0100100; // 2
      4'h3:    seg = 7'b0110000; // 3
      4'h4:    seg = 7'b0011001; // 4
      4'h5:    seg = 7'b0010010; // 5
      4'h6:    seg = 7'b0000010; // 6
      4'h7:    seg = 7'b1111000; // 7
      4'h8:    seg = 7'b0000000; // 8
      4'h9:    seg = 7'b0010000; // 9
      4'hA:    seg = 7'b0001000; // A
      4'hb:    seg = 7'b0000011; // b
      4'hC:    seg = 7'b1000110; // C
      4'hd:    seg = 7'b0100001; // d
      4'hE:    seg = 7'b0000110; // E
      4'hF:    seg = 7'b0001110; // F
      default: seg = 7'b1111111; // blank
    endcase
  end
endmodule

module lab2_ex1 #(parameter [15:0] STUDENT_ID = 16'h4007)
  (input         CLOCK_50,
   input  [3:0]  KEY,
   input  [17:0] SW,
   output [17:0] LEDR,
   output [8:0]  LEDG,
   output [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7);

  wire [6:0] s0, s1, s2, s3;

  assign LEDR = SW;
  assign LEDG = 9'b0;

  hex7seg h0 (.hex(SW[3:0]),   .seg(s0));
  hex7seg h1 (.hex(SW[7:4]),   .seg(s1));
  hex7seg h2 (.hex(SW[11:8]),  .seg(s2));
  hex7seg h3 (.hex(SW[15:12]), .seg(s3));

  hex7seg h4 (.hex(STUDENT_ID[3:0]),   .seg(HEX4));
  hex7seg h5 (.hex(STUDENT_ID[7:4]),   .seg(HEX5));
  hex7seg h6 (.hex(STUDENT_ID[11:8]),  .seg(HEX6));
  hex7seg h7 (.hex(STUDENT_ID[15:12]), .seg(HEX7));

  assign HEX0 = SW[17] ? 7'b1111111 : s0;
  assign HEX1 = SW[17] ? 7'b1111111 : s1;
  assign HEX2 = SW[17] ? 7'b1111111 : s2;
  assign HEX3 = SW[17] ? 7'b1111111 : s3;

endmodule