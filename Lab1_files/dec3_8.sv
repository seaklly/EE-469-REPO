// 3 TO 8 DECODER
`timescale 1ps/1ps
module dec3_8(out, in, en);
	output logic [7:0] out;
	input logic [2:0] in;
	input logic en;
	logic notin2, and0, and1;
	
	// MAKING TWO 2:4 DECODERS TO FORM 3:8 :3
	
	not #50 n0 (notin2 , in[2]);
	and #50 nd0 (and0 , notin2 , en);
	and #50 nd1 (and1 , in[2] , en);
	
	dec2_4 dec0(out[3:0] , in[1:0] , and0);
	dec2_4 dec1(out[7:4] , in[1:0] , and1);
	
endmodule

// this may or may not work idk lmaooooo
// <3
// :D