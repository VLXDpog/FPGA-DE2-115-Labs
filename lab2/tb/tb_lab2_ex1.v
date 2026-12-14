`timescale 1ns/1ps
module tb_lab2_ex1;
  reg         CLOCK_50 = 0;
  reg  [3:0]  KEY = 4'hF;
  reg  [17:0] SW = 0;
  wire [17:0] LEDR;
  wire [8:0]  LEDG;
  wire [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7;
  integer i, errors = 0;

  lab2_ex1 dut (CLOCK_50, KEY, SW, LEDR, LEDG, HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7);

  initial begin
    $dumpfile("tb_lab2_ex1.vcd");
    $dumpvars(0, tb_lab2_ex1);
    for (i = 0; i < 16; i = i + 1) begin
      SW[3:0]   = i[3:0];
      SW[7:4]   = 4'hF - i[3:0];
      SW[11:8]  = i[3:0];
      SW[15:12] = 4'h0;
      SW[17]    = 1'b0;
      #10;
      if (HEX0 === 7'b1111111) errors = errors + 1;
    end
    // Check blanking when SW[17] = 1
    SW[17] = 1'b1;
    #10;
    if (HEX0 !== 7'b1111111 || HEX1 !== 7'b1111111 ||
        HEX2 !== 7'b1111111 || HEX3 !== 7'b1111111) begin
      $display("FAIL lab2_ex1: blanking failed");
      errors = errors + 1;
    end
    $display("%s tb_lab2_ex1 (17 vectors, %0d errors)", errors == 0 ? "PASS" : "FAIL", errors);
    $finish;
  end
endmodule
