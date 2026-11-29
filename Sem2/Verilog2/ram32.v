module ram32 (
	input wire clk,
	input wire start,
	input wire [7:0] a,
	input wire [7:0] b,
	input wire [2:0] N,
	output reg [7:0] out,
	output reg [5:0] id
);
	wire [7:0] alu_out;
	reg [7:0] ram [31:0];
	reg st = 1'b0;
	alu p1 (.a(a), .b(b), .N(N), .out(alu_out));
	always @(posedge clk) begin
		if (start)
			st <= 1'b1;
		if (!id[5] && st) begin
			ram[id[4:0]] <= alu_out;
			id <= id + 1;
		end
		else if (id[5] && st) begin
			out <= ram[id[4:0]];
			id <= id + 1;
		end
	end
endmodule

module alu (
	input wire [7:0]a,
	input wire [7:0]b,
	input wire [2:0]N,
	output reg [7:0]out
);
	always @(*) begin
		case (N)
			3'b000: out = a;
			3'b001: out = a&b;
			3'b010: out = a|b;
			3'b011: out = a^b;
			3'b100: out = ~(a&b);
			3'b101: out = ~(a|b);
			3'b110: out = ~(a^b);
			3'b111: out = ~a;
		endcase
	end
endmodule  
	