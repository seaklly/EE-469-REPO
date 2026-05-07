module flagStorage(enable, reset, clock, WriteData, out);
	input logic enable, reset, clock;
	input logic[3:0] WriteData;
	output logic[3:0] out;

	//4 dffs with same write enable
	generate 
	genvar i;
	for(i=0; i<4; i++) begin: I
		en_D_FF flop(.q(out[i]), .d(WriteData[i]), .en(enable), .reset(reset), .clk(clock));
	end
	endgenerate
endmodule
