module sub (
	input wire clk,
	input wire din,
	output reg [7:0] dout,
	output reg [4:0] adr,
	output reg par,
	output reg curpar,
	output reg valstop,
	output wire [1:0] stopsig
);
	reg [1:0] st = 2'b11;
	reg [1:0] stop = 2'b00;
	reg [4:0] count = 0;
	reg [4:0] rad;
	reg [7:0] rdata;
	reg rpar;
	assign stopsig = stop;
	always @(posedge clk) begin
		if (!(st == 2'b00)) begin
			st <= {st[0], din};
		end
		else begin
			case (count)
				0,1,2,3,4: rad <= {rad[3:0], din};
				5,6,7,8,9,10,11,12: rdata <= {rdata[6:0], din};
				13: rpar <= din;
				14, 15: stop <= {stop[0], din};
			endcase
			if (count > 15) begin
				if (stop == 2'b11)
					valstop <= 1;
				else
					valstop <= 0;
				st <= 2'b11;
				count <= 0;
				dout <= rdata;
				adr <= rad;
				curpar <= ~(^{rad, rdata});
				par <= rpar;
			end
			else
				count <= count + 1;
		end
	end 
endmodule 