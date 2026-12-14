// A8 - Tri-state buffers (book Section 3.1: bufif0, bufif1, notif0, notif1)
`timescale 1ns/1ps
//      (a) 2:1 multiplexer made of two tri-state buffers on one wire
//      (b) a shared bus: two drivers, each with its own enable; Z when nobody drives, X when both drive
module tri_mux2 (input i0, i1, sel, output y);
  // TODO: bufif0 passes i0 when sel = 0, bufif1 passes i1 when sel = 1; both drive the same
  //       wire y
  bufif0 (y, i0, sel);
  bufif1 (y, i1, sel);
endmodule

module tri_bus (input a, en_a, b, en_b, output bus);
  // TODO: two bufif1 gates driving the same wire
  bufif1 (bus, a, en_a);
  bufif0 (bus, b, en_b);

endmodule

module tri_top (input i0, i1, sel, a, en_a, b, en_b, output y, bus);
  tri_mux2 u1 (.i0(i0), .i1(i1), .sel(sel), .y(y));
  tri_bus  u2 (.a(a), .en_a(en_a), .b(b), .en_b(en_b), .bus(bus));
endmodule
