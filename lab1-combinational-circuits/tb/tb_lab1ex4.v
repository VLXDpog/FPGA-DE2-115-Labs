`timescale 1ns/1ps
module tb_lab1ex4;
  reg  [17:0] SW = 0;
  wire [17:0] LEDR;
  wire [7:0]  LEDG;
  integer a, b, cin, errors = 0;
  reg  [4:0] exp;

  lab1ex4 dut (SW, LEDR, LEDG);

  initial begin
    $dumpfile("tb_lab1ex4.vcd");
    $dumpvars(0, tb_lab1ex4);
    for (cin = 0; cin < 2; cin = cin + 1)
      for (a = 0; a < 16; a = a + 1)
        for (b = 0; b < 16; b = b + 1) begin
          SW[3:0] = a[3:0];
          SW[7:4] = b[3:0];
          SW[8]   = cin[0];
          #10;
          exp = a + b + cin;
          if (LEDG[4:0] !== exp) begin
            $display("FAIL ex4: %0d+%0d+%0d -> %0d (exp %0d)", a, b, cin, LEDG[4:0], exp);
            errors = errors + 1;
          end
        end
    $display("%s tb_lab1ex4 (512 vectors, %0d errors)", errors == 0 ? "PASS" : "FAIL", errors);
    $finish;
  end
endmodule
