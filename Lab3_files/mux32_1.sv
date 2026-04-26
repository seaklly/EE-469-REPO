// 32:1 MUX
`timescale 1ps/1ps
module mux32_1(out, in, sel);
	output logic out;
	input logic [31:0] in;
	input logic [4:0] sel;
	
	logic v0, v1;
	
	mux16_1 m0(.out(v0), .in(in[15:0]), .sel(sel[3:0]));
	mux16_1 m1(.out(v1), .in(in[31:16]), .sel(sel[3:0]));
	mux2_1 m2(.out(out), .i0(v0), .i1(v1), .sel(sel[4]));
	
endmodule

module mux32_1_testbench();
	logic [31:0] in;
	logic [4:0] sel;
	logic out;
	mux32_1 dut (.out, .in, .sel);
	initial begin
		sel=5'b00001; in=32'b1010101010101010101010101010101010; #100;
		sel=5'b00010; in=32'b1010101010101010101010101010101010; #100;
		#100;
		
	end
endmodule
