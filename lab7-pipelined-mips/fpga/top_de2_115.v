// top_de2_115: DE2-115 FPGA wrapper for the 5-stage Pipelined MIPS processor
//   KEY[0] = reset (active low), KEY[1] = manual clock step (active low)
//   SW[9]  = 1 for auto-clock (~3 Hz), 0 for manual single-step via KEY[1]
//   HEX7..HEX4 = DataAdrM (16-bit), HEX3..HEX0 = WriteDataM (16-bit)
//   LEDR[0] = MemWriteM, LEDR[7] = cpu_clk, LEDR[9] = done (mem[84] == 7)
module top_de2_115 #(parameter DIV = 23, parameter DB = 19, parameter MEMFILE = "memfile.dat")
                   (input         CLOCK_50,
                    input  [1:0]  KEY,
                    input  [17:0] SW,
                    output [17:0] LEDR,
                    output [6:0]  HEX0, HEX1, HEX2, HEX3,
                    output [6:0]  HEX4, HEX5, HEX6, HEX7);
  wire        reset, step, cpu_clk, memwrite;
  wire [31:0] writedata, dataadr;
  reg  [DIV:0] div = 0;
  reg         done = 0;

  debounce #(DB) dbr (CLOCK_50, ~KEY[0], reset);
  debounce #(DB) dbs (CLOCK_50, ~KEY[1], step);
  always @(posedge CLOCK_50) div <= div + 1'b1;
  assign cpu_clk = SW[9] ? div[DIV] : step;

  top #(MEMFILE) cpu (cpu_clk, reset, writedata, dataadr, memwrite);

  always @(posedge cpu_clk or posedge reset) begin
    if (reset) done <= 1'b0;
    else if (memwrite && dataadr == 32'd84 && writedata == 32'd7) done <= 1'b1;
  end

  hex7seg h0 (writedata[3:0],   HEX0);
  hex7seg h1 (writedata[7:4],   HEX1);
  hex7seg h2 (writedata[11:8],  HEX2);
  hex7seg h3 (writedata[15:12], HEX3);
  hex7seg h4 (dataadr[3:0],     HEX4);
  hex7seg h5 (dataadr[7:4],     HEX5);
  hex7seg h6 (dataadr[11:8],    HEX6);
  hex7seg h7 (dataadr[15:12],   HEX7);

  assign LEDR = {8'b0, done, 1'b0, cpu_clk, 6'b0, memwrite};
endmodule
