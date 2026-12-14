# FPGA Digital System Design Labs – Terasic DE2-115

Hands-on digital design labs written in **Verilog HDL**, synthesized with **Intel Quartus Prime 20.1 Lite**,
simulated with **Icarus Verilog**, and verified on the **Terasic DE2-115** board (Cyclone IV E `EP4CE115F29C7`).

**Skills:** Verilog HDL · RTL design · Gate-level & behavioral modeling · Hierarchical design ·
MIPS Single-Cycle & Multi-Cycle CPU · Pin assignment · FPGA synthesis & programming · Icarus Verilog

---

## Labs

| Lab | Topic | Status |
|-----|-------|--------|
| [Lab 1](lab1-combinational-circuits/) | Combinational circuits: half adder, full adder, 4-bit ripple-carry adder, 2:1 MUX | ✅ Done |
| [Lab 2](lab2/) | 7-segment decoder (`hex7seg`) & 4-bit ALU with carry/overflow/zero/negative flags | ✅ Done |
| [Lab 3](lab3-gate-level-primitives/) | Gate-level primitives & structural design (58 exercises + testbenches: gates, adders, MUX, decoders, sequential) | ✅ Done |
| [Lab 4](lab4-mips-building-blocks/) | MIPS processor building blocks: ALU, register file, memories, fetch unit, board wrapper & testbenches | ✅ Done |
| [Lab 5](lab5-single-cycle-mips/) | Single-Cycle MIPS processor (`mips`, `controller`, `datapath`, `alu`, DE2-115 board wrapper & testbenches) | ✅ Done |
| [Lab 6](lab6-multicycle-mips/) | Multi-Cycle MIPS processor (`maindec` FSM, `datapath`, `mem`, debug wrappers, assembler & testbenches) | ✅ Done |
| [Lab 7](lab7-pipelined-mips/) | 5-Stage Pipelined MIPS processor (IF/ID/EX/MEM/WB, forwarding, load-use stall, branch/jump flush & DE2-115 wrapper) | ✅ Done |

---

## Lab 1 – Combinational Circuits

Each circuit is written in three modeling styles (dataflow, behavioral and gate-level structural),
then mapped to the board's switches (`SW`) and LEDs (`LEDR`, `LEDG`).

| File | Circuit | Board I/O |
|------|---------|-----------|
| [`lab1ex2.v`](lab1-combinational-circuits/lab1ex2.v) | Half adder | `SW[1]`, `SW[2]` → `LEDG[0]` sum, `LEDG[1]` carry |
| [`lab1ex3.v`](lab1-combinational-circuits/lab1ex3.v) | 1-bit full adder | `SW[2:0]` → `LEDG[0]` sum, `LEDG[1]` carry |
| [`lab1ex4.v`](lab1-combinational-circuits/lab1ex4.v) | 4-bit ripple-carry adder (4 × full adder) | `SW[3:0]` + `SW[7:4]` + `SW[8]` → `LEDG[4:0]` |
| [`lab1ex5.v`](lab1-combinational-circuits/lab1ex5.v) | 2-to-1 multiplexer | `SW[1]`, `SW[2]`, sel `SW[3]` → `LEDG[0]` |

```mermaid
flowchart LR
    A0["a0,b0"] --> FA0["FA"] --> FA1["FA"] --> FA2["FA"] --> FA3["FA"] --> C["cout"]
    CIN["cin"] --> FA0
    A1["a1,b1"] --> FA1
    A2["a2,b2"] --> FA2
    A3["a3,b3"] --> FA3
```

### Demo

Exercise 2

https://github.com/user-attachments/assets/84079b33-508f-456c-b16e-ad72b182298f

Exercise 3

https://github.com/user-attachments/assets/f5d888d0-42d9-4fc1-9c1d-a18b47bb235d

Exercise 4

https://github.com/user-attachments/assets/880fa1da-a3c0-44f6-a3be-198ada95296f

Exercise 5

https://github.com/user-attachments/assets/4c2f2f42-d5f2-4236-8a27-a4a239dd8286

<!-- ![4-bit adder running on DE2-115](lab1-combinational-circuits/images/adder_board.jpg) -->
<!-- ![RTL Viewer](lab1-combinational-circuits/images/rtl_viewer.png) -->

![Lab 1 Ex 2 Half Adder Waveform](lab1-combinational-circuits/images/tb_lab1ex2_waveform.png)
![Lab 1 Ex 3 Full Adder Waveform](lab1-combinational-circuits/images/tb_lab1ex3_waveform.png)
![Lab 1 Ex 4 4-Bit Adder Waveform](lab1-combinational-circuits/images/tb_lab1ex4_waveform.png)
![Lab 1 Ex 5 2:1 MUX Waveform](lab1-combinational-circuits/images/tb_lab1ex5_waveform.png)

---

## Lab 2 – 7-Segment Decoder & 4-Bit ALU

- [`lab2_ex1.v`](lab2/lab2_ex1.v): Hex-to-7-segment decoder (`hex7seg`) and multi-digit display mapping on DE2-115.
- [`lab2_ex2.v`](lab2/lab2_ex2.v): 4-bit ALU (`alu4`) with `c` (carry), `v` (overflow), `z` (zero), and `n` (negative) flags.
- Quartus project: [`lab2.qpf`](lab2/lab2.qpf), [`lab2.qsf`](lab2/lab2.qsf), [`DE2_115_pins.qsf`](lab2/DE2_115_pins.qsf), [`lab2.sdc`](lab2/lab2.sdc).

### Demo

**Ex 1 – 7-Segment Decoder on DE2-115:** `HEX7..HEX4` displays Student ID `4007`, `HEX3..HEX0` displays `2026` from `SW[15:0]`:

![Lab 2 Ex 1 7-Segment Board Demo](lab2/images/lab2_ex1_board_demo.jpg)

**Ex 2 – 4-Bit ALU on DE2-115 (`HEX6=a`, `HEX4=b`, `HEX2=op`, `HEX0=y`, `LEDG[3:0]={N,V,C,Z}`):**
- `op = 0 (ADD)`: `9 + 0 = 9`
- `op = 2 (AND)`: `1 & 1 = 1`
- `op = 4 (XOR)`: `1 ^ 1 = 0` (`LEDG[0]` Zero flag ON)

![Lab 2 Ex 2 4-Bit ALU Board Demo](lab2/images/lab2_ex2_board_demo.gif)

![Lab 2 Ex 1 7-Segment Decoder Waveform](lab2/images/tb_lab2_ex1_waveform.jpg)
![Lab 2 Ex 2 4-Bit ALU Waveform](lab2/images/tb_lab2_ex2_waveform.jpg)

---

## Lab 3 – Gate-Level Primitives & Structural Design

- [`design/`](lab3-gate-level-primitives/design/): Gate-level Verilog modules (`A1`–`G2`) built using Verilog primitives and hierarchical instantiation.
- [`tb/`](lab3-gate-level-primitives/tb/): 58 self-checking testbenches.
- Run simulations with Icarus Verilog via [`run.sh`](lab3-gate-level-primitives/run.sh) (see [`README.txt`](lab3-gate-level-primitives/README.txt)).

### Demo

![Lab 3 B5a 4-Bit Ripple-Carry Adder Waveform](lab3-gate-level-primitives/images/tb_B5a_waveform.png)

---

## Lab 4 – MIPS Building Blocks

- [`rtl/`](lab4-mips-building-blocks/rtl/): Core datapath components (`adder`, `alu`, `regfile`, `imem`, `dmem`, `fetch`, `flopr`, `flopenr`, `mux2`, `signext`, `sl2`).
- [`board/`](lab4-mips-building-blocks/board/) & [`tb/`](lab4-mips-building-blocks/tb/): DE2-115 board wrapper and unit testbenches (see [`README.txt`](lab4-mips-building-blocks/README.txt)).

### Demo

![Lab 4 MIPS ALU Waveform](lab4-mips-building-blocks/images/tb_alu_waveform.png)

---

## Lab 5 – Single-Cycle MIPS Processor

- [`rtl/`](lab5-single-cycle-mips/rtl/): Full single-cycle MIPS CPU (`mips`, `controller`, `maindec`, `aludec`, `datapath`, memories, `top`).
- [`exp6/`](lab5-single-cycle-mips/exp6/), [`board/`](lab5-single-cycle-mips/board/), [`tb/`](lab5-single-cycle-mips/tb/): Extended instructions, DE2-115 board integration, and testbenches (see [`README.txt`](lab5-single-cycle-mips/README.txt)).

### Demo

![Lab 5 Single-Cycle MIPS Waveform](lab5-single-cycle-mips/images/tb_top_waveform.jpg)

---

## Lab 6 – Multi-Cycle MIPS Processor

- [`src/`](lab6-multicycle-mips/src/): Multi-cycle MIPS RTL (`mips`, `controller`, `maindec` FSM, `datapath`, `dp_fetch`, `dp_mem`, `dp_rtype`, unified `mem`).
- [`fpga/`](lab6-multicycle-mips/fpga/), [`prog/`](lab6-multicycle-mips/prog/), [`tb/`](lab6-multicycle-mips/tb/): FPGA wrappers, MIPS assembly programs + `asm.py`, and testbenches (`run_lab.sh`).

### Demo

![DE2-115 Lab 6 Board Demo](lab6-multicycle-mips/images/de2_115_lab0_board.jpg)
![ALU Testbench Waveform](lab6-multicycle-mips/images/tb_alu_waveform.png)
![Controller FSM Waveform](lab6-multicycle-mips/images/tb_controller_waveform.png)
![Full Datapath Waveform](lab6-multicycle-mips/images/tb_dp_full_waveform.jpg)
![Multi-Cycle CPU Top Waveform](lab6-multicycle-mips/images/tb_top_waveform.jpg)

---

## Lab 7 – 5-Stage Pipelined MIPS Processor

- [`src/`](lab7-pipelined-mips/src/): Complete 5-stage Pipelined MIPS RTL (`mips`, `datapath`, `controller`, `hazard` unit with forwarding, load-use stall & branch/jump flush, `alu`, `regfile`, `imem`, `dmem`, `floprc`, `flopenrc`).
- [`fpga/`](lab7-pipelined-mips/fpga/): DE2-115 FPGA wrapper (`top_de2_115.v`, `de2_115.qsf`, `de2_115.sdc`, `debounce.v`, `hex7seg.v`).
- [`tb/`](lab7-pipelined-mips/tb/) & [`prog/`](lab7-pipelined-mips/prog/): Self-checking `tb_top.v` running `memfile.dat` (`PASS` in 23 cycles: `mem[84] <= 7`).

### Demo

![5-Stage Pipelined MIPS Waveform](lab7-pipelined-mips/images/tb_top_waveform.png)

---

## How to run (Quartus Prime)

1. Open the lab's `.qpf` project in **Intel Quartus Prime** (e.g. `lab1-combinational-circuits/lab1.qpf` or `lab2/lab2.qpf`).
2. Choose the **Top-level entity** under **Assignments → Settings → General**.
3. **Processing → Start Compilation**.
4. **Tools → Programmer** → load `output_files/*.sof` → **Start**.

---

## Author

**Đậu Ngọc Đức** – Computer Engineering student, aspiring RTL Design & Verification Engineer
📧 Daungocduc2006@gmail.com
