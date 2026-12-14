`timescale 1ns/1ps
// imem: instruction memory (ROM), 64 words, loaded from a hex file
//   word address = byte address / 4  ->  a = pc[7:2]
//   FILE: the program; Quartus and the simulators both accept $readmemh
module imem #(parameter FILE = "lab4_prog.dat")
            (input  [5:0]  a,
             output [31:0] rd);
            reg [31:0] RAM [0:63];
            initial $readmemh(FILE, RAM);
            assign rd = RAM[a];
  // TODO: declare reg [31:0] RAM [0:63]; load it with $readmemh(FILE, RAM); rd = RAM[a]   (Experiment 4)
endmodule
