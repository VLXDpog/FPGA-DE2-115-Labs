Lab 7 - 5-Stage Pipelined MIPS Processor (Terasic DE2-115)
=============================================================

1. Simulate with Icarus Verilog:
     iverilog -g2012 -o sim.vvp src/*.v tb/tb_top.v && vvp sim.vvp
   Expected: PASS tb_top: Pipelined MIPS wrote 7 to address 84 in 23 cycles!

2. Synthesize & program on DE2-115 (Intel Quartus Prime 20.1 Lite):
   - Open lab7.qpf (top-level entity: top_de2_115, device: EP4CE115F29C7).
   - KEY[0]: reset (active low), KEY[1]: manual clock step (active low).
   - SW[9] = 1: auto-clock (~3 Hz), SW[9] = 0: manual single-step via KEY[1].
   - HEX7..HEX4: DataAdrM[15:0], HEX3..HEX0: WriteDataM[15:0].
   - LEDR[0]: MemWriteM, LEDR[7]: cpu_clk, LEDR[9]: done (mem[84] == 7).
