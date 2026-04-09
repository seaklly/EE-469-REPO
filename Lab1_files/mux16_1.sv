// 16:1 MUX
module mux16_1(out, in, sel);
	output logic out;
	input logic [15:0] in;
	input logic [3:0] sel;
	
	logic v0, v1;
	
	mux8_1 m0(.out(v0), .in(in[7:0]), .sel(sel[2:0]));
	mux8_1 m1(.out(v1), .in(in[15:8]), .sel(sel[2:0]));
	mux2_1 m2(.out(out), .i0(v0), .i1(v1), .sel(sel[3]));
	
endmodule
