module segm7(input wire x0, input wire x1, input wire x2, input wire x3,
	output wire z1,
	output wire z2, output wire z3, output wire z4, output wire z5, output wire z6, output wire z7
);
	assign z1 = (x1&~x3) | (x0&x2&~x3) | (~x0&~x2&~x3) | (~x1&~x2&x3);
	assign z2 = (x0&x1&~x3) | (x1&~x2&~x3) | (~x1&~x2) | (~x0&~x1&~x3);
	assign z3 = (x0&x1&~x3) | (x2&~x3) | (~x1&~x2);
	assign z4 = (x1&~x2&~x3) | (~x0&x1&~x3) | (~x1&~x2&x3) | (~x0&~x1&~x2) | (x0&~x1&x2&~x3);
	assign z5 = (~x0&x1&~x3) | (~x0&~x1&~x2);
	assign z6 = (~x0&x2&~x3) | (~x1&~x2&x3) | (~x0&~x1&~x2) | (~x1&x2&~x3);
	assign z7 = (x1&~x2&~x3) | (~x0&x1&~x3) | (~x1&~x2&x3) | (~x1&x2&~x3);

endmodule 