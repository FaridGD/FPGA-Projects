module stack (
	input wire clk,
	input wire push,
	input wire pop,
	input wire [7:0] data,
	output reg [7:0] top,
	output wire full,
	output wire empty
);
	reg [4:0] sp;
	assign full = (sp == 31);
	assign empty = (sp == 0);
	reg [7:0] stack [31:0];
	always @(posedge clk) begin
		if (push && !pop && !full) begin
			stack[sp] <= data;
			sp <= sp + 1;
		end
		else if (pop && !push && !empty) begin
			top <= stack[sp-1];
			sp <= sp - 1;
		end
	end
endmodule 


