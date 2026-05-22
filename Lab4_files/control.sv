module control(instruction, Reg2Loc, MemToReg, ALUSrc, RegWrite, MemWrite, MemRead, BrTaken, UncondBr, ALUop, IType, SType, Jump, Link, storedFlags, ALUout, aluNeg, aluOverflow, aluZero, Db);
	input logic [31:0] instruction;
	input logic [3:0] storedFlags;
	input logic [63:0] ALUout, Db;
	input logic aluNeg, aluOverflow, aluZero;
	output logic Reg2Loc, MemToReg, ALUSrc, RegWrite, MemWrite, MemRead, BrTaken, UncondBr, IType, SType, Jump, Link;
	output logic [2:0] ALUop;

	always_comb begin
		Reg2Loc = 0; 
		MemToReg = 0; 
		ALUSrc= 0; 
		RegWrite = 0; 
		MemWrite = 0;
		MemRead = 0;
		BrTaken = 0; 
		UncondBr = 0;
		ALUop = 3'b000; 
		IType = 0; 
		SType = 0; 
		Jump = 0; 
		Link = 0; 
	
		casex (instruction[31:21])
			11'b1001000100x: begin
				Reg2Loc = 0; 
				MemToReg = 0; 
				ALUSrc= 1; 
				RegWrite = 1; 
				MemWrite = 0; 
				BrTaken = 0; 
				UncondBr = 0;
				ALUop = 3'b010; 
				IType = 1; 
				SType = 0; 
				Jump = 0; 
				Link = 0; 
				MemRead = 0; // ADDI
			end
			11'b10101011000: begin
				Reg2Loc = 1; 
				MemToReg = 0; 
				ALUSrc= 0; 
				RegWrite = 1; 
				MemWrite = 0; 
				BrTaken = 0; 
				ALUop = 3'b010; 
				IType = 0; 
				SType = 1; 
				Jump = 0; 
				Link = 0; 
				MemRead = 0;// ADDS
			end
			11'b000101xxxxx: begin
				RegWrite = 0; 
				MemToReg = 0;  
				MemWrite = 0; 
				BrTaken = 1; 
				UncondBr = 1; 
				SType = 0; 
				Jump = 0; 
				Link = 0; 
				MemRead = 0; // B unconditional full 26b address
			end
			11'b01010100xxx: begin
				Reg2Loc = 0; 
				MemToReg = 0; 
				UncondBr = 0; 
				BrTaken = (aluNeg != aluOverflow); 
				RegWrite = 0; 
				MemWrite = 0; 
				Link = 0; 
				MemRead = 0;
				Jump = 0; // B.cond / B.LT
			end
			11'b11010110000: begin
				Reg2Loc = 0;
				UncondBr = 0;
				BrTaken = 1;
				RegWrite = 0; 
				MemToReg = 0; 
				MemWrite = 0;
				Link = 0;
				SType = 0; 
				Jump = 1; // BR branch to register
			end
			11'b10110100xxx: begin
				Reg2Loc = 0; 
				MemToReg = 0; 
				ALUSrc= 0; 
				RegWrite = 0; 
				MemWrite = 0; 
				BrTaken = (Db == 64'b0); 
				ALUop = 3'b000; 
				SType = 0; 
				Jump = 0; 
				Link = 0; 
				MemRead = 0;// CBZ
			end
			11'b11111000010: begin
				ALUSrc = 1; 
				MemToReg = 1; 
				RegWrite = 1; 
				MemWrite = 0; 
				BrTaken = 0; 
				ALUop = 3'b010; 
				IType = 0; 
				SType = 0; 
				Jump = 0; 
				Link = 0; 
				MemRead = 1; // LDUR
			end
			11'b11111000000: begin
				Reg2Loc = 0; 
				MemToReg = 0; 
				ALUSrc= 1; 
				RegWrite = 0; 
				MemWrite = 1; 
				BrTaken = 0; 
				ALUop = 3'b010; 
				IType = 0; 
				SType = 0; 
				Jump = 0; 
				Link = 0; 
				MemRead = 0;// STUR
			end
			11'b11101011000: begin
				Reg2Loc = 1; 
				MemToReg = 0; 
				ALUSrc= 0; 
				RegWrite = 1; 
				MemWrite = 0; 
				BrTaken = 0;
				ALUop = 3'b011; 
				IType = 0; 
				SType = 1; 
				Jump = 0; 
				Link = 0; 
				MemRead = 0;// SUBS
			end
			11'b100101xxxxx: begin
				RegWrite = 1; 
				MemToReg = 0; 
				MemWrite = 0; 
				BrTaken = 1; 
				UncondBr = 1; 
				SType = 0; 
				Jump = 0; 
				Link = 1; 
				MemRead = 0; // BL Branch w Link
			end
			default: begin
			end
		endcase
	end
endmodule
