// 2 TO 4 DECODER
// en = enable
`timescale 1ps/1ps
module dec2_4(out, in, en);
	output logic [3:0] out;
	input logic [1:0] in;
	input logic en;
	logic not0, not1;
	
	// ASSIGNING EACH OUT BIT
//	assign out[0] = (~in[0] & ~in[1] & en);
//	assign out[1] = (in[0] & ~in[1] & en);
//	assign out[2] = (~in[0] & in[1] & en);
//	assign out[3] = (in[0] & in[1] & en);
	
	not #50 n0 (not0 , in[0]);
	not #50 n1 (not1 , in[1]);
	
	and #50 a0 (out[0] , not0 , not1, en);
	and #50 a1 (out[1] , in[0] , not1, en);
	and #50 a2 (out[2] , not0 , in[1], en);
	and #50 a3 (out[3] , in[0] , in[1], en);
	
	
endmodule

// Hi Sam! ૮ ˶ᵔ ᵕ ᵔ˶ ა
// my code is perfect, amazin, and flawless
	
