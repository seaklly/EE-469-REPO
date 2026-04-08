// 5 TO 32 DECODER
module dec5_32(out, in, en);
	output logic [31:0] out;
	input logic [4:0] in;
	input logic en;
	logic [3:0] d;
	
	// 5:32 from one 2:4 and four 3:8
	// :3
	
	dec2_4 dec0(d , in[4:3] , en);
	
	dec3_8 dec1(out[7:0] , in[2:0] , d[0]);
	dec3_8 dec2(out[15:8] , in[2:0] , d[1]);
	dec3_8 dec3(out[23:16] , in[2:0] , d[2]);
	dec3_8 dec4(out[31:24] , in[2:0] , d[3]);
	
	
	
	
endmodule
