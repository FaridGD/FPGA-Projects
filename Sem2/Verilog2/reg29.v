module reg29 (
	input wire mode,
	input wire [28:0] data,
	input wire din,
	input wire clk,
	output reg [28:0] out
);
	always @(posedge clk) begin
		if (mode) begin
			out = data;
		end
		else if (!mode) begin
			out = {out[27:0], din};
		end
		
	end

endmodule 
