// C9 - BCD to 7-segment decoder for the DE2-115 HEX displays (segments are ACTIVE LOW: 0 = on)
`timescale 1ns/1ps
//      inputs A B C D (A = MSB), valid codes 0 - 9 (10 - 15 are don't-cares)
//      active-high minimized equations (book Example 3.10 derives segment a):
//      a = A + C + BD + B'D'        b = B' + C'D' + CD          c = B + C' + D
//      d = A + B'D' + B'C + CD' + BC'D                          e = B'D' + CD'
//      f = A + C'D' + BC' + BD'     g = A + B'C + BC' + CD'
//      hex[0] = segment a ... hex[6] = segment g ; hex[i] = NOT(segment)
module seg7_gl (input [3:0] bcd, output [6:0] hex);
  wire A = bcd[3], B = bcd[2], C = bcd[1], D = bcd[0];
  wire An, Bn, Cn, Dn;
  wire sa, sb, sc, sd, se, sf, sg;
  wire a1, a2, b1, b2, d1, d2, d3, d4, e1, e2, f1, f2, f3, g1, g2, g3;
  // TODO: inverters; AND terms; one OR per segment; NOT (or use NOR directly) because the
  //       display is active low
  not (An, A);
  not (Bn, B);
  not (Cn, C);
  not (Dn, D);
  
  and (a1, B,  D);
  and (a2, Bn, Dn);
  or  (sa, A, C, a1, a2);

  and (b1, C,  D);
  and (b2, Cn, Dn);
  or  (sb, Bn, b1, b2);
  
  or  (sc, B, Cn, D);

  and (d1, Dn, Bn);
  and (d2, Bn, C);
  and (d3, C,  Dn);
  and (d4, B, Cn, D);
  or  (sd, d1, d2, d3, d4, A);

  and (e1, Bn, Dn);
  and (e2, C,  Dn);
  or  (se, e1, e2);

  and (f1, Cn, Dn);
  and (f2, B,  Cn);
  and (f3, B,  Dn);
  or  (sf, f1, f2, f3, A);

  and (g1, Bn, C);
  and (g2, B,  Cn);
  and (g3, C,  Dn);
  or  (sg, g1, g2, g3, A);

  assign hex[0] = ~sa;
  assign hex[1] = ~sb;
  assign hex[2] = ~sc;
  assign hex[3] = ~sd;
  assign hex[4] = ~se;
  assign hex[5] = ~sf;
  assign hex[6] = ~sg;
  
endmodule
