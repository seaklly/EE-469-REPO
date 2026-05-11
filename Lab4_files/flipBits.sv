`timescale 1ps/1ps
// CONVERTS TO TWOS COMPLIMENT
module flipBits(in, out);
	input logic[63:0] in;
	output logic[63:0] out;
	logic [63:0] flipped, carryout;
	genvar i;
	generate 
	for(i=0; i<64; i++) begin: I
		not #(50) flip (flipped[i], in[i]);
	end
	endgenerate
	
	// NOW ADD 1
	fullAdder first(.A(flipped[0]), .B(1'b1), .cin(1'b0), .sum(out[0]), .cout(carryout[0]));
	
	genvar j;
	generate
	
	for(j=1; j<64; j++) begin: J
		fullAdder add(.A(flipped[j]), .B(1'b0), .cin(carryout[j - 1]), .sum(out[j]), .cout(carryout[j]));
	end
	endgenerate
endmodule

	