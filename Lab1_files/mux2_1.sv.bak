`timescale 1ps/1ps
module mux2_1(out, i0, i1, sel);
	output logic out;
	input logic i0, i1, sel;
	
	logic and1, and2, not1;
	
	// assign out = (i1 & sel) | (i0 & ~sel);
	
	and #50 g0 (and1 , i1 , sel);
	not #50 g1 (not1 , sel);
	and #50 g2 (and2 , i0, not1);
	or #50 g3 (out , and1 , and2);
	
endmodule



//module mux2_1_testbench();
//	logic i0, i1, sel;
//	logic out;
//	mux2_1 dut (.out, .i0, .i1, .sel);
//	initial begin
//		sel=0; i0=0; i1=0; #10;
//		sel=0; i0=0; i1=1; #10;
//		sel=0; i0=1; i1=0; #10;
//		sel=0; i0=1; i1=1; #10;
//		sel=1; i0=0; i1=0; #10;
//		sel=1; i0=0; i1=1; #10;
//		sel=1; i0=1; i1=0; #10;
//		sel=1; i0=1; i1=1; #10;
//	end
//endmodule
