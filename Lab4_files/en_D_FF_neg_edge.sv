// Enabled DFF for building registers! Enable allows
// for storing values in the registers!
module en_D_FF_neg_edge(q , d , en, reset , clk);
	output reg q;
	input d , reset, clk, en;
	logic mux_out;
	
	// 2:1 Mux that acts as an "Enable Switch"
	mux2_1 m0(.out(mux_out), .i0(q), .i1(d), .sel(en));
	
	// DFF
	D_FF_neg_edge dff0(.q(q) , .d(mux_out) , .reset(reset) , .clk(clk));
	
endmodule
