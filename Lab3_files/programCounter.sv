module programCounter(branch, address);
	input logic branch;
	logic[63:0] nextAddy, branchAddy;
	output logic[63:0] address;
	
	//normal instruction + 4
	fullAdder();
	//branch instruction
	fullAdder();
	//choose which instruction address is next
	mux2_1_64b choose(.out(address), .i0(nextAddy), .i1(branchAddy), .sel(branch));
	
endmodule
