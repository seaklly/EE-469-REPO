module alu(A, B, cntrl, result, negative, zero, overflow, carry_out);
	input logic[63:0] A, B;
	input logic[2:0] cntrl;
	output logic[63:0] result;
	output logic negative, zero, overflow, carry_out;
	logic[63:0] addOut, subOut, andOut, orOut, xorOut;
	logic[63:0] addCout, subCout, flipB;
	
	fullAdder addFirst(.A(A[0]), .B(B[0]), .cin(1'b0), .sum(addOut[0]), .cout(addCout[0]));
	genvar i;
	generate
	
	for(i=1; i<64; i++) begin: I
		fullAdder add(.A(A[i]), .B(B[i]), .cin(addCout[i - 1]), .sum(addOut[i]), .cout(addCout[i]));
	end
	endgenerate
	
	flipBits negB(.in(B), .out(flipB));
	genvar j;
	generate

	for(j=0; j<64; j++) begin: J
		fullAdder sub(.A(A[j]), .B(flipB[j]), .cin(subCout[j]), .sum(subOut[j]), .cout(subCout[j]));
	end
	endgenerate
	
	andBitwise anded(A, B, andOut);
	
	orBitwise ored(A, B, orOut);
	
	xorBitwise xored(A, B, xorOut);
	
	//PASS B 0, ADD 2, SUBTRACT 3, AND 4, OR 5, XOR 6
	mux8_1_64b head(.out(result), .in0(B), .in1(64'b0), .in2(addOut), .in3(subOut), .in4(andOut), .in5(orOut), .in6(xorOut), .in7(64'b0), .sel(cntrl));
endmodule
