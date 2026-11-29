module decoder (input wire x0, input wire x1, input wire x2, output wire [7:0] d);
	wire n0 = ~x0;
	wire n1 = ~x1;
	wire n2 = ~x2;
	assign d[0] = n2&n1&n0;
	assign d[1] = n2&n1&x0;
	assign d[2] = n2&x1&n0;
	assign d[3] = n2&x1&x0;
	assign d[4] = x2&n1&n0;
	assign d[5] = x2&n1&x0;
	assign d[6] = x2&x1&n0;
	assign d[7] = x2&x1&x0;
endmodule

module multi(input wire x0, input wire x1, input wire x2,
input wire [15:0] d0, input wire [15:0] d1, input wire [15:0] d2,
input wire [15:0] d3, input wire [15:0] d4, input wire [15:0] d5,
input wire [15:0] d6, input wire [15:0] d7, output wire [15:0] out);
	wire [7:0] code;
	decoder c1 (.x0(x0), .x1(x1), .x2(x2), .d(code));
	assign out = ({16{code[0]}}&d0) | ({16{code[1]}}&d1) | ({16{code[2]}}&d2) | ({16{code[3]}}&d3) |
			({16{code[4]}}&d4) | ({16{code[5]}}&d5) | ({16{code[6]}}&d6) | ({16{code[7]}}&d7);
endmodule