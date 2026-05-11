// 4:1 MUX
module mux4_1_64b(out, i00, i01, i10, i11, sel0, sel1);
	output logic [63:0] out;
	input logic [63:0] i00, i01, i10, i11;
	input logic sel0, sel1;
	logic [63:0] v0, v1;
	mux2_1_64b m0(.out(v0), .i0(i00), .i1(i01), .sel(sel0));
	mux2_1_64b m1(.out(v1), .i0(i10), .i1(i11), .sel(sel0));
	mux2_1_64b m2(.out(out), .i0(v0), .i1(v1), .sel(sel1));
endmodule

