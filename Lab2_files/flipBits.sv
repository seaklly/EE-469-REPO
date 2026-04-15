`timescale 1ps/1ps
module flipBits(in, out);
	input logic[63:0] in;
	output logic[63:0] out;
	logic flip;
	
	generate 
	genvar i;
	for(i=0; i<64; i++) begin: I
		not #(50) flip (out[i], in[i]);
	end
	endgenerate
endmodule

	