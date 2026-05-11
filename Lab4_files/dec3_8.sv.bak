// 3 TO 8 DECODER
module dec3_8(out, in, en);
	output logic [7:0] out;
	input logic [2:0] in;
	input logic en;
	
	// MAKING TWO 2:4 DECODERS TO FORM 3:8 :3
	
	dec2_4 dec0(out[3:0] , in[1:0] , ~in[2] & en);
	dec2_4 dec1(out[7:4] , in[1:0] , in[2] & en);
	
endmodule

// this may or may not work idk lmaooooo
// <3
// :D