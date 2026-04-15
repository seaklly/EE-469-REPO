`timescale 1ps/1ps
module xorBitwise(A, B, out);
	input logic[63:0] A, B;
	output logic[63:0] out;
	logic xorBit;
	
	generate 
	genvar i;
	for(i=0; i<64; i++) begin: I
		xor #(50) xorBit (out[i], A[i], B[i]);
	end
	endgenerate
endmodule
