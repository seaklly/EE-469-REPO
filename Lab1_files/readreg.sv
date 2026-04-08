//each 32x64 register
module readreg(enable, reset, clock, in, out);
	input logic enable, reset, clock;
	input logic[31:0] in;
	logic dffout;
	output logic out;

	//64 dffs with same write enable
	generate 
	genvar i;
	for(i=0; i<64; i++) begin: I
		D_FF flop(dffout, enable, reset, clock);
	end
	endgenerate
endmodule
