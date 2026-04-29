module programCounter(current, condAd, brAd, condbr, branch, address, neg1, zero1, over1, carry1, neg2, zero2, over2, carry2);
   input logic[63:0] current;
	input logic[18:0] condAd;
	input logic[25:0] brAd;
	input logic condbr, branch;
	logic[63:0] nextAddy, condAddy, brAddy, branchAddy, shifted, branched;
	output logic neg1, zero1, over1, carry1, neg2, zero2, over2, carry2;
	output logic[63:0] address;
	
	//normal instruction + 4
	alu normal(.A(current), .B(16'h0000000000000004), .cntrl(3'b100), .result(nextAddy), .negative(neg1), .zero(zero1), .overflow(over1), .carry_out(carry1));
	//branch address
	signExtend cond #(19)(.in(condAd), .out(condAddy));
	signExtend br #(26)(.in(brAd), .out(brAddy));
	mux2_1_64b beforeshift(.out(branchAddy), .i0(condAddy), .i1(brAddy), .sel(condbr));
	shifter shift(.value(branchAddy), .direction(0), .distance(5'b00010), .result(shifted));
	alu (.A(current), .B(shifted), .cntrl(3'b100), .result(branched), .negative(neg2), .zero(zero2), .overflow(over2), .carry_out(carry2));
	//choose which instruction address is next
	mux2_1_64b choose(.out(address), .i0(nextAddy), .i1(branched), .sel(branch));
	//TODO: HOW ARE WE KEEPING TRACK OF NEXT ADDY AFTER BRANCH
	
endmodule
