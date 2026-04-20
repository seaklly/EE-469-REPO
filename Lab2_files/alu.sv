`timescale 1ps/1ps
module alu(A, B, cntrl, result, negative, zero, overflow, carry_out);
	input logic[63:0] A, B;
	input logic[2:0] cntrl;
	output logic[63:0] result;
	output logic negative, zero, overflow, carry_out;
	logic[63:0] addOut, subOut, andOut, orOut, xorOut, resultCarry;
	logic[63:0] addCout, subCout, flipB;
	
	
	// ADD FIRST
	fullAdder addFirst(.A(A[0]), .B(B[0]), .cin(1'b0), .sum(addOut[0]), .cout(addCout[0]));
	
	// ADD THE REST
	genvar i;
	generate
	
	for(i=1; i<64; i++) begin: I
		fullAdder add(.A(A[i]), .B(B[i]), .cin(addCout[i - 1]), .sum(addOut[i]), .cout(addCout[i]));
	end
	endgenerate
	
	// FLIP BITS FOR SUBTRACT
	flipBits negB(.in(B), .out(flipB));
	
	// SUBTRACT FIRST
	fullAdder subFirst(.A(A[0]), .B(flipB[0]), .cin(1'b0), .sum(subOut[0]), .cout(subCout[0]));
	
	// SUBTRACT THE REST
	genvar j;
	generate

	for(j=1; j<64; j++) begin: J
		fullAdder sub(.A(A[j]), .B(flipB[j]), .cin(subCout[j - 1]), .sum(subOut[j]), .cout(subCout[j]));
	end
	endgenerate
	
	// BITWISE GATES
	
	andBitwise anded(A, B, andOut);
	
	orBitwise ored(A, B, orOut);
	
	xorBitwise xored(A, B, xorOut);
	
	//PASS B 0, ADD 2, SUBTRACT 3, AND 4, OR 5, XOR 6
	mux8_1_64b head(.out(result), .in0(B), .in1(64'b0), .in2(addOut), .in3(subOut), .in4(andOut), .in5(orOut), .in6(xorOut), .in7(64'b0), .sel(cntrl));
	
	// SELECTING CORRECT CARRY OUT FOR SETTING FLAGS (Lets us check for overflow n stuff)
	mux8_1_64b flags(.out(resultCarry), .in0(64'b0), .in1(64'b0), .in2(addCout), .in3(subCout), .in4(64'b0), .in5(64'b0), .in6(64'b0), .in7(64'b0), .sel(cntrl));
	
	// SETTING FLAGS
	xor #(50) overflowflag (overflow , resultCarry[63] , resultCarry[62]); // seeing if last two carry outs differ
	and #(50) negativeflag (negative , result[63] , 1'b1 ); // checking most significant bit
	and #(50) carryflag (carry_out , resultCarry[63] , 1'b1 ); // passing through result carry out
	zeroflag zerof(.num(result), .out(zero));
	
endmodule
