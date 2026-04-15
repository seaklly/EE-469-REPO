`timescale 1ps/1ps
module andBitwise(A, B, out);
	input logic[63:0] A, B;
	output logic[63:0] out;
	logic andBit;
	
	generate 
	genvar i;
	for(i=0; i<64; i++) begin: I
		and #(50) andBit (out[i], A[i], B[i]);
	end
	endgenerate
endmodule
