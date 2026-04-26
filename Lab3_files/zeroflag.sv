`timescale 1ps/1ps
module zeroflag(num, out);
	input logic[63:0] num;
	logic [63:0] orOut;
	output logic out;
	
	or #(50) (orOut[0], 0, num[0]);
	generate
	genvar i;
	for(i=1; i<64; i++) begin: I
		or #(50) (orOut[i], num[i], orOut[i-1]);
	end
	endgenerate
	not #(50) (out, orOut[63]);
endmodule
