// 8:1 MUX
module mux8_1(out, in, sel);
	output logic out;
	input logic [7:0] in;
	input logic [2:0] sel;
	
	logic v0, v1;
	
	mux4_1 m0(.out(v0), .i00(in[0]), .i01(in[1]), .i10(in[2]), .i11(in[3]), .sel0(sel[0]), .sel1(sel[1]));
	mux4_1 m1(.out(v1), .i00(in[4]), .i01(in[5]), .i10(in[6]), .i11(in[7]), .sel0(sel[0]), .sel1(sel[1]));
	mux2_1 m2(.out(out), .i0(v0), .i1(v1), .sel(sel[2]));
	
endmodule

