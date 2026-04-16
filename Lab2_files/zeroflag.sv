`timescale 1ps/1ps
module zeroflag(num, out);
	input logic[63:0] num;
	output logic out;
	
	generate
	genvar i;
	for(i=0; i<64; i++) begin: I
		xnor #(50) (out, 0, num[i]);
	end
	endgenerate
endmodule
