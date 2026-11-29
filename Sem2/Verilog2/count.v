module count (
	input wire clk,
	input wire rst,
	input wire l,
	output reg [28:0]out
);
	always @(posedge clk) begin
		if (rst)
			out <= 29'b0;
		else if (~l)
			out <= out + 1;
		else
			out <= out - 1;
	end

endmodule 