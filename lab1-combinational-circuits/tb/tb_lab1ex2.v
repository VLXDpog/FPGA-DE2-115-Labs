`timescale 1ns/1ps
module tb_lab1ex2;
  reg  [17:0] SW = 0;
  wire [17:0] LEDR;
  wire [7:0]  LEDG;
  integer i, errors = 0;

  lab1ex2 dut (SW, LEDR, LEDG);

  initial begin
    $dumpfile("tb_lab1ex2.vcd");
    $dumpvars(0, tb_lab1ex2);
    for (i = 0; i < 4; i = i + 1) begin
      {SW[2], SW[1]} = i[1:0];
      #10;
      if (LEDG[1:0] !== (SW[1] + SW[2])) begin
        $display("FAIL ex2: a=%b b=%b -> LEDG[1:0]=%b", SW[1], SW[2], LEDG[1:0]);
        errors = errors + 1;
      end
    end
    $display("%s tb_lab1ex2 (4 vectors, %0d errors)", errors == 0 ? "PASS" : "FAIL", errors);
    $finish;
  end
endmodule
