`timescale 1ns/1ps
module tb_lab1ex5;
  reg  [17:0] SW = 0;
  wire [17:0] LEDR;
  wire [7:0]  LEDG;
  integer i, errors = 0;
  reg exp;

  lab1ex5 dut (SW, LEDR, LEDG);

  initial begin
    $dumpfile("tb_lab1ex5.vcd");
    $dumpvars(0, tb_lab1ex5);
    for (i = 0; i < 8; i = i + 1) begin
      SW[3:1] = i[2:0]; // SW[3]=sel, SW[2]=i1, SW[1]=i0
      #10;
      exp = SW[3] ? SW[2] : SW[1];
      if (LEDG[0] !== exp) begin
        $display("FAIL ex5: sel=%b i1=%b i0=%b -> %b (exp %b)", SW[3], SW[2], SW[1], LEDG[0], exp);
        errors = errors + 1;
      end
    end
    $display("%s tb_lab1ex5 (8 vectors, %0d errors)", errors == 0 ? "PASS" : "FAIL", errors);
    $finish;
  end
endmodule
