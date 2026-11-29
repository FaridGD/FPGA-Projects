module rg (
	input wire [7:0] D,
	input wire [4:0] adr,
	input wire clk,
	output reg Dout,
	output wire [4:0] id,
	output wire [7:0] Do,
	output wire full,
	output wire emp
);
	reg [4:0] count = 5'b0;
	reg [7:0] Dv;
	reg [4:0] adrv;
	assign id = count;
	assign Do = Dv;
	assign full = (count > 17);
	assign emp = (count == 0);
	always @(posedge clk) begin	
		if (emp) begin
			Dv = D;
			adrv = adr;
		end
		if (Dv == 0) begin
			Dout <= 1'b1;
			count <= 0;
		end
		else if (full) begin
			count <= 0;
			Dout <= 1'b1;
		end
		else begin
			count <= count + 1;
			case (count)
				0, 1: Dout <= 1'b0;
				2,3,4,5,6: Dout <= adrv[6 - count];
				7,8,9,10,11,12,13,14: Dout <= Dv[14 - count];
				15: Dout <= ~(^{adrv, Dv});
				default:  Dout <= 1'b1;
			endcase
		end
	end 
endmodule 
	