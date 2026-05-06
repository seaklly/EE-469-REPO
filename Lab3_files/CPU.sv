module CPU();
	logic[63:0] address;
	logic[31:0] instruction;
	
	//command addresses
	always_comb begin
		//ADDI = 1001000100
		//ADDS = 10101011000
		//B Imm26 = 000101
		//B.LT Imm19 = 01010100 (+less than code at end 0x0B)
		//BR Rd = 11010110000
		//CBZ Rd Imm19 = 10110100
		//LDUR Rd, [Rn, #Imm9] = 11111000010
		//STUR Rd, [Rn, #Imm9] = 11111000000
		//SUBS Rd, Rn, Rm = 11101011000
	end
	
	logic[63:0] Ab, Rd, Rm;
	logic Reg2Loc;
	mux2_1_64b AbMUX(.out(Ab), .i0(Rd), .i1(Rm), .sel(Reg2Loc));
	
	logic[63:0] Da, Db;
	assign address = 0;
	instructmem instruction(.address(address), .instruction(instruction), .clk(clk));
	regfile reggy(.ReadData1(Da), .ReadData2(Db), .WriteData(), .ReadRegister1(), 
					.ReadRegister2(), .WriteRegister(), .RegWrite(), .clk(clk));
	programCounter pc(.current(), .condAd(), .brAd(), .condbr(), .branch(), .address()
					.neg1(), .zero1(), .over1(), .carry1(), .neg2(), .zero2(), .over2(), .carry2());
	
	logic ALUSrc, ALUZero, MemWrite, MemToReg;
	logic[2:0] ALUOp;
	logic[8:0] DAddr9;
	logic[63:0] DAddr, DAddy, ALUOut, DOut, Dw;
	signExtend #(9)(.in(DAddr9), .out(DAddr));
	mux2_1_64b AluMUX(.out(DAddy), .i0(Db), .i1(DAddr), .sel(ALUSrc));
	alu registers(.A(Da), .B(DAddy), .cntrl(ALUOp), .result(ALUOut), .negative(), .zero(ALUZero), .overflow(), .carry_out());
	mux2_1_64b MemRegMUX(.out(Dw), .i0(ALUOut), .i1(DOut), .sel(MemToReg));
	
	datamem dm(.address(ALUOut), .write_enable(MemWrite), .read_enable(), .write_data(Db), .clk(clk), .xfer_size(), .read_data(DOut));
	
	//use casex so can put do not cares
	casex begin
		ADDI: begin
		end
		ADDS: begin
		end
		B Imm26: begin
		end 
		B.LT Imm19: begin
		end 
		BR Rd: begin
		end 
		CBZ Rd Imm19: begin
		end 
		LDUR Rd, [Rn, #Imm9]: begin
		end
		STUR Rd, [Rn, #Imm9]: begin
		end 
		SUBS Rd, Rn, Rm: begin
		end 
	end

endmodule
