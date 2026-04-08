//top level big picture runner
module regfile(init, out);
	//default clock
	input logic[4:0] init;
	logic SYSTEM_CLOCK;
	logic enable, reset;
	logic[63:0] muxout;
	output logic[63:0] out;
	
	//5:32 decoder
	logic[31:0] decout;
	dec5_32 decode(decout, init, enable);
	
	//32 32x64 registers
	logic[63:0] regout;
	generate 
	genvar i;
	for(i=0; i<31; i++) begin: I
		readreg read(enable, reset, SYSTEM_CLOCK, decout, regout);
	end
	endgenerate
	//hardcode reg 31 to zero
	readreg zero(enable, reset, SYSTEM_CLOCK, decout, 0);
	
	//2 big multiplexer blocks (64x32:1)
	generate 
	genvar j;
	for(j=0; j<64; j++) begin: J
		mux32_1 big(muxout, regout);
	end
	endgenerate
	generate 
	genvar k;
	for(k=0; k<63; k++) begin: K
		mux32_1 big(out, regout);
	end
	endgenerate
endmodule
