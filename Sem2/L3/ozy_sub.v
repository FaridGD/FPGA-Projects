module ozy_sub (
	input wire clk,
	input wire [7:0] din,
	input wire [4:0] tadr,
	output wire tdata,
	output wire [4:0] id,
	output wire [7:0] data,
	output wire [4:0] adr,
	output wire eqpar,
	output wire tpar,
	output wire cpar
);
	wire ozy_out;
	assign tdata = ozy_out;
	wire ozydata;
	wire [1:0] stop;
	assign eqpar = (tpar == cpar);
	ozy p1 (.din(din), .adr(tadr), .clk(clk), .out(ozy_out), .dout(ozydata), .id(id));
	sub p2 (.clk(clk), .din(ozy_out), .dout(data), .adr(adr), .par(tpar), .curpar(cpar), .stopsig(stop));
endmodule 
