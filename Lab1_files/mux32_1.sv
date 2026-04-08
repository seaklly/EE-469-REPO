module mux32_1(out, in);
	input logic[31:0] in;
	output logic out;
	
	mux16_1 m1();
	mux16_1 m2();

endmodule