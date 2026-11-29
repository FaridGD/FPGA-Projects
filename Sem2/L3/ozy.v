module ozy (
	input wire [7:0] din,
	input wire [4:0] adr,
	input wire clk,
	output wire out,
	output wire [7:0] dout,
	output wire [4:0] id
);
	wire rd;
	reg [7:0] ram [31:0];
	reg [5:0] count;
	reg [7:0] data;
	rg u_rg (.D(data), .adr(adr), .clk(clk), .Dout(out), .Do(dout), .id(id), .emp(rd));
	always @(posedge clk) begin
		if (rd & count[5]) begin
			data <= ram[count[4:0]];
			count <= count + 1;
		end
		if (~count[5]) begin
			ram[count[4:0]] <= din;
			count <= count + 1;
		end
	end

endmodule 