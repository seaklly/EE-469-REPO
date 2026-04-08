// 2 TO 4 DECODER
// en = enable
module dec2_4(out, in, en);
	output logic [3:0] out;
	input logic [1:0] in;
	input logic en;
	
	// ASSIGNING EACH OUT BIT
	assign out[0] = (~in[0] & ~in[1] & en);
	assign out[1] = (in[0] & ~in[1] & en);
	assign out[2] = (~in[0] & in[1] & en);
	assign out[3] = (in[0] & in[1] & en);
endmodule

// Hi Sam! ૮ ˶ᵔ ᵕ ᵔ˶ ა
// my code is perfect, amazin, and flawless
	
