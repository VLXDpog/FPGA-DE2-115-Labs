// A3 - NOR is also universal: NOT, OR, AND, NAND and XNOR built from 2-input NOR gates only
`timescale 1ns/1ps
module nor_universal (input a, b,
                      output y_not, y_or, y_and, y_nand, y_xnor);
  wire n_ab, na, nb, n_and, x1, x2;
  // TODO: NOT = NOR(a,a); OR = NOT(NOR); AND = NOR(a',b'); NAND = NOT(AND); XNOR = 4 NOR
  //       gates
nor (na, a, a);
nor (nb, b, b);
nor (n_ab, a, b);

nor (y_not, a, a);

nor (y_or, n_ab, n_ab);

nor (y_and, na, nb);

nor (y_nand, y_and, y_and);

nor (x1, a, n_ab);
nor (x2, b, n_ab);
nor (y_xnor, x1, x2);

endmodule
