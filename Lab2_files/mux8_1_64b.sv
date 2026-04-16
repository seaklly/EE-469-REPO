// 8:1 MUX
module mux8_1_64b(out, in0, in1, in2, in3, in4, in5, in6, in7, sel);
	output logic [63:0] out;
	input logic [63:0] in0, in1, in2, in3, in4, in5, in6, in7;
	input logic [2:0] sel;
	
	logic [63:0] v0, v1;
	
	mux4_1_64b m0(.out(v0), .i00(in0), .i01(in1), .i10(in2), .i11(in3), .sel0(sel[0]), .sel1(sel[1]));
	mux4_1_64b m1(.out(v1), .i00(in4), .i01(in5), .i10(in6), .i11(in7), .sel0(sel[0]), .sel1(sel[1]));
	mux2_1_64b m2(.out(out), .i0(v0), .i1(v1), .sel(sel[2]));
	
endmodule

