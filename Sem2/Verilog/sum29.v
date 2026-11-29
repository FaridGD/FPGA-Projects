module sum29(input wire [28:0] a, input wire [28:0] b, input wire pin, output wire pout, output wire [28:0] sum);
	wire pout1;
	wire pout2;
	wire pout3;
	wire pout4;
	sum16 c1 (.a(a[15:0]), .b(b[15:0]), .pin(pin), .pout(pout1), .sum(sum[15:0]));
	sum4 c2 (.a(a[19:16]), .b(b[19:16]), .pin(pout1), .pout(pout2), .sum(sum[19:16]));
	sum4 c3 (.a(a[23:20]), .b(b[23:20]), .pin(pout2), .pout(pout3), .sum(sum[23:20]));
	sum4 c4 (.a(a[27:24]), .b(b[27:24]), .pin(pout3), .pout(pout4), .sum(sum[27:24]));
	sum1 c5 (.a(a[28]), .b(b[28]), .pin(pout4), .pout(pout), .sum(sum[28]));

endmodule	

module sum16(input wire [15:0] a, input wire [15:0] b, input wire pin, output wire pout, output wire [15:0] sum);
	wire pout1;
	wire pout2;
	wire pout3;
	sum4 c1 (.a(a[3:0]), .b(b[3:0]), .pin(pin), .pout(pout1), .sum(sum[3:0]));
	sum4 c2 (.a(a[7:4]), .b(b[7:4]), .pin(pout1), .pout(pout2), .sum(sum[7:4]));
	sum4 c3 (.a(a[11:8]), .b(b[11:8]), .pin(pout2), .pout(pout3), .sum(sum[11:8]));
	sum4 c4 (.a(a[15:12]), .b(b[15:12]), .pin(pout3), .pout(pout), .sum(sum[15:12]));
endmodule 

module sum4(input wire [3:0] a, input wire [3:0] b, input wire pin, output wire pout, output wire [3:0] sum);
	wire pout1;
	wire pout2;
	wire pout3;
	sum1 c1 (.a(a[0]), .b(b[0]), .pin(pin), .pout(pout1), .sum(sum[0]));
	sum1 c2 (.a(a[1]), .b(b[1]), .pin(pout1), .pout(pout2), .sum(sum[1]));
	sum1 c3 (.a(a[2]), .b(b[2]), .pin(pout2), .pout(pout3), .sum(sum[2]));
	sum1 c4 (.a(a[3]), .b(b[3]), .pin(pout3), .pout(pout), .sum(sum[3]));
endmodule 

module sum1(input wire a, input wire b, input wire pin, output wire pout, output wire sum);
	assign sum = a^b^pin;
	assign pout = (a&b) | (a&pin) | (b&pin);
endmodule 
