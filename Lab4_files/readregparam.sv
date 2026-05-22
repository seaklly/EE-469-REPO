module readregparam #(parameter size=1)(enable, reset, clock, WriteData, out);
	input logic enable, reset, clock;
	input logic[(size-1):0] WriteData;
	output logic[size-1:0] out;
	
	generate 
	genvar i;
	for(i=0; i<size; i++) begin: I
		en_D_FF flop(.q(out[i]), .d(WriteData[i]), .en(enable), .reset(reset), .clk(clock));
	end
	endgenerate
	
endmodule
