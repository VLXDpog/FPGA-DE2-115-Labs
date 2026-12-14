`timescale 1ns/1ps
module tb_lab1ex3;
  reg  [17:0] SW = 0;
  wire [17:0] LEDR;
  wire [7:0]  LEDG;
  integer i, errors = 0;

  lab1ex3 dut (SW, LEDR, LEDG);

  initial begin
    $dumpfile("tb_lab1ex3.vcd");
    $dumpvars(0, tb_lab1ex3);
    for (i = 0; i < 8; i = i + 1) begin
      SW[2:0] = i[2:0];
      #10;
      if (LEDG[1:0] !== (SW[0] + SW[1] + SW[2])) begin
        $display("FAIL ex3: A=%b B=%b Cin=%b -> LEDG[1:0]=%b", SW[0], SW[1], SW[2], LEDG[1:0]);
        errors = errors + 1;
      end
    end
    $display("%s tb_lab1ex3 (8 vectors, %0d errors)", errors == 0 ? "PASS" : "FAIL", errors);
    $finish;
  end
endmodule
