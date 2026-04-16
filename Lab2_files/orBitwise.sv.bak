`timescale 1ps/1ps
module orBitwise(A, B, out);
	input logic[63:0] A, B;
	output logic[63:0] out;
	logic orBit;
	
	generate 
	genvar i;
	for(i=0; i<64; i++) begin: I
		or #(50) orBit (out[i], A[i], B[i]);
	end
	endgenerate
endmodule
