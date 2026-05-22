// Generate 64bit register
module readreg_negedge(enable, reset, clock, WriteData, out);
	input logic enable, reset, clock;
	input logic[63:0] WriteData;
	output logic[63:0] out;

	//64 dffs with same write enable
	generate 
	genvar i;
	for(i=0; i<64; i++) begin: I
		en_D_FF_neg_edge flop(.q(out[i]), .d(WriteData[i]), .en(enable), .reset(reset), .clk(clock));
	end
	endgenerate
endmodule
