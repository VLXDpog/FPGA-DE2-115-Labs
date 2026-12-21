// top_de2_115: Multi-cycle MIPS top level for the Terasic DE2-115 (Cyclone IV E, 50 MHz)
//   KEY[0] = reset, KEY[1] = step (keys are ACTIVE LOW), SW[9] = run
//   SW[7:5] = sel, SW[4:0] = addr, SW[8] = upper / lower 16 bits
//   HEX3..HEX0 = value, HEX4 = FSM state, HEX5 = sel, HEX7..HEX6 = off
//   LEDR[3:0] = state, LEDR[7] = CPU clock, LEDR[8] = MemWrite, LEDR[9] = done
module top_de2_115 (input         CLOCK_50,
                    input  [1:0]  KEY,
                    input  [17:0] SW,
                    output [17:0] LEDR,
                    output [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7);
  wire [31:0] value;
  wire [3:0]  state;
  wire        mw, done, cclk;
  cpu_board #(.DIV(23), .DB(19)) board (CLOCK_50, ~KEY[0], ~KEY[1], SW[9], SW[7:5], SW[4:0],
                                        value, state, mw, done, cclk);
  wire [15:0] half = SW[8] ? value[31:16] : value[15:0];
  hex7seg h0 (half[3:0],       HEX0);
  hex7seg h1 (half[7:4],       HEX1);
  hex7seg h2 (half[11:8],      HEX2);
  hex7seg h3 (half[15:12],     HEX3);
  hex7seg h4 (state,           HEX4);
  hex7seg h5 ({1'b0, SW[7:5]}, HEX5);
  assign HEX6 = 7'b1111111;
  assign HEX7 = 7'b1111111;
  assign LEDR = {8'b0, done, mw, cclk, 3'b0, state};
endmodule
