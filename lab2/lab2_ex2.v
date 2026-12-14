module alu4 (input  [3:0] a, input [3:0] b, input [2:0] op,
             output reg [3:0] y, output reg c, output reg v,
             output z, output n);
  reg [4:0] t;                         // Biến tạm 5-bit để giữ cả bit nhớ (t[4])
  always @(*) begin
    t = 5'b0; y = 4'b0; c = 1'b0; v = 1'b0;      // Giá trị mặc định
    case (op)
      3'b000: begin
  t = {1'b0, a} + {1'b0, b};
  y = t[3:0];
  c = t[4];
  v = (a[3] == b[3]) && (y[3] != a[3]); // Cùng dấu cộng nhau ra khác dấu -> Tràn!
end
		3'b001: begin
  t = {1'b0, a} + {1'b0, ~b} + 5'b1;
  y = t[3:0];
  c = t[4];
  v = (a[3] != b[3]) && (y[3] != a[3]);
end
 
		3'b010: begin
  t = a & b;
  y = t[3:0];
  c = 1'b0;
  v = 1'b0;
end
		3'b011: begin
  t = a|b;
  y = t[3:0];
  c = 1'b0;
  v = 1'b0;
end
		3'b100: begin
  t = a ^ b;
  y = t[3:0];
  c = 1'b0;
  v = 1'b0;
end
		3'b101: begin
  t = ~ a;
  y = t[3:0];
  c = 1'b0;
  v = 1'b0;
end
		3'b110: begin
  t = a << 1;
  y = t[3:0];
  c = a[0];
  v = 1'b0;
end
		3'b111: begin
  t = a << 1;
  y = t[3:0];
  c = a[0];
  v = 1'b0;
end
 
      default: ;
    endcase
  end
	assign n = y[3];
	assign z = (y == 4'b0000);
  
endmodule

module lab2_ex2 (input CLOCK_50, input [3:0] KEY, input [17:0] SW,
                 output [17:0] LEDR, output [8:0] LEDG,
                 output [6:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7);
  wire [3:0] a = SW[3:0];
  wire [3:0] b = SW[7:4];
  wire [3:0] y;
  wire [2:0] op = SW[10:8];
  wire c, v, z, n;
  alu4 u_alu (.a(a), .b(b), .op(op), .y(y), .c(c), .v(v), .z(z), .n(n));
  assign LEDR = {7'b0, SW[10:0]};
  assign LEDG = {5'b0, n, v, c, z};
  hex7seg h0 (.hex(y),           .seg(HEX0));
  hex7seg h2 (.hex({1'b0, op}),  .seg(HEX2));
  hex7seg h4 (.hex(b),           .seg(HEX4));
  hex7seg h6 (.hex(a),           .seg(HEX6));
  assign HEX1 = 7'h7F, HEX3 = 7'h7F, HEX5 = 7'h7F, HEX7 = 7'h7F;
endmodule