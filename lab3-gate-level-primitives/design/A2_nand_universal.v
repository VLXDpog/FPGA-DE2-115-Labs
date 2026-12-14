// A2 - NAND is a universal gate: NOT, AND, OR, NOR and XOR built from 2-input NAND gates only
`timescale 1ns/1ps
module nand_universal (input a, b,
                       output y_not, y_and, y_or, y_nor, y_xor);
  wire n_ab, na, nb, n_or, x1, x2;
  // TODO: NOT = NAND(a,a); AND = NOT(NAND); OR = NAND(a',b'); NOR = NOT(OR); XOR = 4 NAND
  //       gates

  nand (n_ab, a, b);
  nand (na, a, a);
  nand (nb, b, b);

  nand (y_not, a, a);

  nand (y_and, n_ab, n_ab);

  nand (y_or, na, nb);

  nand (y_nor, y_or, y_or);

  nand (x1, a, n_ab);
  nand (x2, n_ab, b);
  nand (y_xor, x1, x2);
endmodule
