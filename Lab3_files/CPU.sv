module CPU();
	
	// CONTROL SIGNALS!
	logic ALUSrc, ALUZero, MemWrite, RegWrite, MemToReg, Reg2Loc, BrTaken, UncondBr; 
	logic IType, Jump, SType, MemRead, Link;
	logic [2:0] ALUop;
	
	
	//		logic[63:0] Ab;
	//		mux2_1_64b AbMUX(.out(Ab), .i0(Rd), .i1(Rm), .sel(Reg2Loc));
	//		
	//		
	//		logic[63:0] address;
	//		logic[31:0] instruction;
	//		logic[63:0] Da, Db;
	//		assign address = 0;
	//		instructmem instruction(.address(address), .instruction(instruction), .clk(clk));
	//		regfile reggy(.ReadData1(Da), .ReadData2(Db), .WriteData(), .ReadRegister1(), 
	//						.ReadRegister2(), .WriteRegister(), .RegWrite(), .clk(clk));
	//		programCounter pc(.current(), .condAd(), .brAd(), .condbr(), .branch(), .address()
	//						.neg1(), .zero1(), .over1(), .carry1(), .neg2(), .zero2(), .over2(), .carry2());
	//		
	//		logic[63:0] DAddr, DAddy, ALUOut, DOut, Dw;
	//		signExtend #(9)(.in(DAddr9), .out(DAddr));
	//		mux2_1_64b AluMUX(.out(DAddy), .i0(Db), .i1(DAddr), .sel(ALUSrc));
	//		alu registers(.A(Da), .B(DAddy), .cntrl(ALUOp), .result(ALUOut), .negative(ALUNegative), .zero(ALUZero), .overflow(ALUOverflow), .carry_out(ALUCarryOut));
	//		mux2_1_64b MemRegMUX(.out(Dw), .i0(ALUOut), .i1(DOut), .sel(MemToReg));
	//		
	//		datamem dm(.address(ALUOut), .write_enable(MemWrite), .read_enable(), .write_data(Db), .clk(clk), .xfer_size(), .read_data(DOut));
	
	
	
	// DECODING INSTRUCTION
	//ADDI = 1001000100
	//ADDS = 10101011000
	//B Imm26 = 000101
	//B.LT Imm19 = 01010100 (+less than code at end 0x0B)
	//BR Rd = 11010110000
	//CBZ Rd Imm19 = 10110100
	//LDUR Rd, [Rn, #Imm9] = 11111000010
	//STUR Rd, [Rn, #Imm9] = 11111000000
	//SUBS Rd, Rn, Rm = 11101011000
	//BL imm26 = 100101
		
	// REGISTER Inputs
	logic [4:0] Rd, Rn, Rm;
	
	assign Rd = instruction[4:0]; // destination
	assign Rn = instruction[9:5]; // first
	assign Rm = instruction[20:16]; // second
		
	// IMMEDIATE Inputs
	logic [8:0] imm9;
	logic [11:0] imm12;
	logic [18:0] imm19;
	logic [25:0] imm26;
	
	assign imm9 = instruction[20:12]; // For D type STUR & LDUR
	assign imm12 = instruction[21:10]; // For I type ADDI
	assign imm19 = instruction[23:5]; // For CB type CBZ / B.LT
	assign imm26 = instruction[25:0]; // For B type B unconditional
	
	// ------ <<[[[ WIRING EVERYTHING TOGETHER ]]]>> --------
	
	// intermediate wires (written in green labels on design)
	logic [63:0] Da, Db, imm9SE, imm12SE, immOUT, ALUin2, ALUout, Dout, Muxout; // Main
	logic [4:0] Ab;
	logic [63:0] imm19SE, imm26SE, AddrOUT, Addr4, AddrTarget, pcPlus4, pc, nextpc; // PC counter
	// ALU flags
	logic ALUNegative, ALUZero, ALUOverflow, ALUCarryOut;
	// STORED flags (these update after s type instruction
	logic [3:0] storedFlags // ORDER: [carryout, overflow, negative, zero]
	
	// MODULES
	mux2_1_5b mux1(.out(Ab), .i0(Rd), .i1(Rm), .sel(Red2Loc)); // MUX 1
	
	regfile registerfile(.ReadData1(Da), .ReadData2(Db), .WriteData(Muxout), 
	.ReadRegister1(Rn), .ReadRegister2(Ab), .WriteRegister(Rd), .RegWrite(RegWrite), .clk(clk)); // REGISTER FILE
	
	mux2_1_64b mux2(.out(ALUin2), .i0(Db), .i1(immOUT), .sel(ALUSrc)); // MUX 2
	
	signExtend #(.size(64)) SE1 (.in(imm9), .out(imm9SE)); // Sign Extender 1
	signExtend #(.size(64)) SE2 (.in(imm12), .out(imm12SE)); // Sign Extender 2
	
	mux2_1_64b muxI(.out(immOUT), .i0(imm9SE), .i1(imm12SE), .sel(IType)); // MUX I (forgot ab this one lol)
	
	alu alu1(.A(Da), .B(ALUin2), .cntrl(ALUop), .result(ALUout), .negative(ALUNegative), .zero(ALUZero), 
	.overflow(ALUOverflow), .carry_out(ALUCarryOut); // ALU
	
	flagStorage flagstore (.enable(SType), .reset(0), .clock(clk), 
	.WriteData({ALUCarryOut , ALUOverflow, ALUNegative, ALUZero}), .out(storedFlags)); // FLAG STORAGE (FOR S TYPE)
	
	datamem (.address(ALUout), .write_enable(MemWrite), .read_enable(), write_data, clk, .xfer_size(4'b1000), read_data);
	
	
	
		
	// CASEX OPCODE DETECTION & CONTROL UNIT
	// Changes control signals based on opcode
	always_comb begin
		casex (instruction[31:21])
			11'b1001000100x: Reg2Loc = 0; ALUSrc= 1; RegWrite = 1; MemWrite = 0; BrTaken = 0; ALUop = 3'b010 IType = 1; SType = 0; Jump = 0; // ADDI
			11'b10101011000: Reg2Loc = 1; ALUSrc= 0; RegWrite = 1; MemWrite = 0; BrTaken = 0; ALUop = 3'b010 IType = 0; SType = 0; Jump = 0;// ADDS
			11'b000101xxxxx: RegWrite = 0; MemWrite = 0; BrTaken = 1; UncondBr = 1; SType = 0; Jump = 0; // B unconditional full 26b address
			11'b01010100xxx: Reg2Loc = UncondBr = 0; BrTaken = (StoredNegative != StoredOverflow); RegWrite = 0; MemWrite = 0; // B.cond / B.LT
			11'b11010110000: RegWrite = 0; MemWrite = 0; SType = 0; Jump = 1; // BR branch to register
			11'b10110100xxx: Reg2Loc = 0; ALUSrc= 0; RegWrite = 0; MemWrite = 0; BrTaken = ALUZero; ALUop = 3'b000; SType = 0; Jump = 0; // CBZ
			11'b11111000010: ALUSrc = 1; MemToReg = 1; RegWrite = 1; MemWrite = 0; BrTaken = 0; ALUop = 3'b010; IType = 0; SType = 0; Jump = 0; // LDUR
			11'b11111000000: Reg2Loc = 0; ALUSrc= 1; RegWrite = 0; MemWrite = 1; BrTaken = 0; ALUop = 3'b010 IType = 0; SType = 0; Jump = 0; // STUR
			11'b11101011000: Reg2Loc = 1; ALUSrc= 0; RegWrite = 1; MemWrite = 0; BrTaken = 0; ALUop = 3'b011 IType = 0; SType = 0; Jump = 0; // SUBS
		endcase
	end

endmodule
