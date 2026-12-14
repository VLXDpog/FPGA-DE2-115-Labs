// tb_top: Self-checking testbench for the 5-stage Pipelined MIPS processor
//   Runs mipstest (memfile.dat) and verifies final store mem[84] = 7.
`timescale 1ns/1ps
module tb_top;
  reg         clk;
  reg         reset;
  wire [31:0] WriteDataM, DataAdrM;
  wire        MemWriteM;

  top dut (clk, reset, WriteDataM, DataAdrM, MemWriteM);

  initial begin
    $dumpfile("tb_top.vcd");
    $dumpvars(0, tb_top);
    reset = 1;
    #22;
    reset = 0;
  end

  always begin
    clk = 1; #5;
    clk = 0; #5;
  end

  integer cycles = 0;
  always @(negedge clk) begin
    if (!reset) begin
      cycles = cycles + 1;
      if (MemWriteM) begin
        $display("cycle %0d: mem[%0d] <= %0d (0x%08h)", cycles, DataAdrM, WriteDataM, WriteDataM);
        if (DataAdrM === 84 && WriteDataM === 7) begin
          $display("PASS tb_top: Pipelined MIPS wrote 7 to address 84 in %0d cycles!", cycles);
          $finish;
        end else if (DataAdrM !== 80) begin
          $display("FAIL tb_top: unexpected write mem[%0d]=%0d", DataAdrM, WriteDataM);
          $finish;
        end
      end
      if (cycles > 200) begin
        $display("FAIL tb_top: timeout after %0d cycles", cycles);
        $finish;
      end
    end
  end
endmodule
