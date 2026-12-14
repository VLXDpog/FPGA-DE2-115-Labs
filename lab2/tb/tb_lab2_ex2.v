`timescale 1ns/1ps
module tb_lab2_ex2;
  reg         CLOCK_50 = 0;
  reg  [3:0]  KEY = 4'hF;
  reg  [17:0] SW = 0;
  wire [17:0] LEDR;
  wire [8:0]  LEDG;
  wire [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7;
  integer errors = 0;

  lab2_ex2 dut (CLOCK_50, KEY, SW, LEDR, LEDG, HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7);

  task check(input [3:0] a, input [3:0] b, input [2:0] op,
             input [3:0] exp_y, input exp_c, input exp_v, input exp_z, input exp_n);
    begin
      SW[3:0]  = a;
      SW[7:4]  = b;
      SW[10:8] = op;
      #10;
      if (dut.y !== exp_y || LEDG[3:0] !== {exp_n, exp_v, exp_c, exp_z}) begin
        $display("FAIL op=%b a=%h b=%h -> y=%h flags(n,v,c,z)=%b (exp y=%h %b)",
                 op, a, b, dut.y, LEDG[3:0], exp_y, {exp_n, exp_v, exp_c, exp_z});
        errors = errors + 1;
      end
    end
  endtask

  initial begin
    $dumpfile("tb_lab2_ex2.vcd");
    $dumpvars(0, tb_lab2_ex2);
    // op=000 ADD: normal, carry, signed overflow
    check(4'h3, 4'h4, 3'b000, 4'h7, 0, 0, 0, 0);
    check(4'hF, 4'h1, 3'b000, 4'h0, 1, 0, 1, 0);
    check(4'h7, 4'h1, 3'b000, 4'h8, 0, 1, 0, 1);
    // op=001 SUB: 5-5=0, 3-5=-2, -8-1=+7 (overflow)
    check(4'h5, 4'h5, 3'b001, 4'h0, 1, 0, 1, 0);
    check(4'h3, 4'h5, 3'b001, 4'hE, 0, 0, 0, 1);
    check(4'h8, 4'h1, 3'b001, 4'h7, 1, 1, 0, 0);
    // op=010 AND, 011 OR, 100 XOR, 101 NOT, 110/111 SHL
    check(4'hA, 4'hC, 3'b010, 4'h8, 0, 0, 0, 1);
    check(4'hA, 4'h3, 3'b011, 4'hB, 0, 0, 0, 1);
    check(4'hA, 4'hF, 3'b100, 4'h5, 0, 0, 0, 0);
    check(4'hF, 4'h0, 3'b101, 4'h0, 0, 0, 1, 0);
    check(4'h5, 4'h0, 3'b110, 4'hA, 1, 0, 0, 1);
    check(4'h2, 4'h0, 3'b111, 4'h4, 0, 0, 0, 0);
    $display("%s tb_lab2_ex2 (12 vectors, %0d errors)", errors == 0 ? "PASS" : "FAIL", errors);
    $finish;
  end
endmodule
