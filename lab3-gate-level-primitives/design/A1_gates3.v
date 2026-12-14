// A1 - All basic gates with three inputs (built-in primitives)
`timescale 1ns/1ps
module gates3_gl (input a, b, c,
                  output y_and, y_or, y_nand, y_nor, y_xor, y_xnor, y_not, y_buf);
  // TODO: instantiate one built-in primitive per output: and, or, nand, nor, xor, xnor (3
  //       inputs each), not a, buf a
    and (y_and, b, c);
    or  (y_or, b, c);
    nand(y_nand, b, c);
    nor (y_nor, b, c);
    xor (y_xor, b, c);
    xnor(y_xnor, b, c);
    not (y_not, a);
    buf (y_buf, a);
endmodule
