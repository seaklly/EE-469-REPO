`timescale 1ps/1ps

module CPU(clk, reset);
	
	// INSTRUCTION
	logic [31:0] instruction;
	
	input logic clk, reset;
	
	// CONTROL SIGNALS!
	logic ALUSrc, MemWrite, RegWrite, MemToReg, Reg2Loc, BrTaken, UncondBr; 
	logic IType, Jump, SType, MemRead, Link;
	logic [2:0] ALUop;
		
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
	
	// -------------- << WIRING EVERYTHING TOGETHER >> ----------------
	
	// intermediate wires (written in green labels on design)
	logic [63:0] Da, Db, imm9SE, imm12SE, immOUT, ALUin2, ALUout, Dout, Muxout, LinkMuxOut1; // Main
	logic [4:0] Ab, LinkMuxOut2;
	logic [63:0] imm19SE, imm26SE, Addrout, Addr4, AddrTarget, pcPlus4, pc, nextpc, nextpctemp; // PC counter
	// ALU flags
	logic ALUNegative, ALUZero, ALUOverflow, ALUCarryOut;
	// STORED flags (these update after s type instruction)
	logic [3:0] storedFlags; // ORDER: [carryout, overflow, negative, zero]
	
	// MAIN MODULES
	mux2_1_5b mux1(.out(Ab), .i0(Rd), .i1(Rm), .sel(Reg2Loc)); // MUX 1
	
	mux2_1_64b muxlink1(.out(LinkMuxOut1), .i0(Muxout), .i1(pcPlus4), .sel(Link)); // MUX LINK 1
	
	mux2_1_5b muxlink2(.out(LinkMuxOut2), .i0(Rd), .i1(5'b11110), .sel(Link)); // MUX LINK 2
	
	regfile registerfile(.ReadData1(Da), .ReadData2(Db), .WriteData(LinkMuxOut1), 
	.ReadRegister1(Rn), .ReadRegister2(Ab), .WriteRegister(LinkMuxOut2), .RegWrite(RegWrite), .clk(clk)); // REGISTER FILE
	
	mux2_1_64b mux2(.out(ALUin2), .i0(Db), .i1(immOUT), .sel(ALUSrc)); // MUX 2
	
	signExtend #(.size(9)) SE1 (.in(imm9), .out(imm9SE)); // Sign Extender 1
	signExtend #(.size(12)) SE2 (.in(imm12), .out(imm12SE)); // Sign Extender 2
	
	mux2_1_64b muxI(.out(immOUT), .i0(imm9SE), .i1(imm12SE), .sel(IType)); // MUX I (forgot ab this one lol)
	
	alu alu1(.A(Da), .B(ALUin2), .cntrl(ALUop), .result(ALUout), .negative(ALUNegative), .zero(ALUZero), 
	.overflow(ALUOverflow), .carry_out(ALUCarryOut)); // ALU
	
	flagStorage flagstore(.enable(SType), .reset(reset), .clock(clk), 
	.WriteData({ALUCarryOut , ALUOverflow, ALUNegative, ALUZero}), .out(storedFlags)); // FLAG STORAGE (FOR S TYPE)
	
	datamem datamemory(.address(ALUout), .write_enable(MemWrite), .read_enable(MemRead), .write_data(Db), .clk(clk),
	.xfer_size(4'd8), .read_data(Dout)); // DATA MEMORY
	
	mux2_1_64b mux3(.out(Muxout), .i0(ALUout), .i1(Dout), .sel(MemToReg)); // MUX 3
	
	// PC MODULES
	programCounter prgmcntr(.pc_out(pc), .pc_in(nextpc), .reset(reset), .clk(clk)); // PROGRAM COUNTER
	
	instructmem instrmem(.address(pc), .instruction(instruction), .clk(clk)); // INSTRUCTION MEMORY
	
	signExtend #(.size(19)) SE3 (.in(imm19), .out(imm19SE)); // Sign Extender 3
	signExtend #(.size(26)) SE4 (.in(imm26), .out(imm26SE)); // Sign Extender 4
	
	mux2_1_64b mux4(.out(Addrout), .i0(imm19SE), .i1(imm26SE), .sel(UncondBr)); // MUX 4
	
	lsl2 mul4(.in(Addrout), .out(Addr4)); // Left Shift By 2 (Multiply Relative Addresses by 4)
	
	alu adder1(.A(pc), .B(64'd4), .cntrl(3'b010), .result(pcPlus4), .negative(), .zero(), 
	.overflow(), .carry_out()); // ADDER 1 to make PC + 4
	
	alu adder2(.A(pc), .B(Addr4), .cntrl(3'b010), .result(AddrTarget), .negative(), .zero(), 
	.overflow(), .carry_out()); // ADDER 2 to make PC + (branch amount)*4
	
	mux2_1_64b mux5(.out(nextpctemp), .i0(pcPlus4), .i1(AddrTarget), .sel(BrTaken)); // MUX 5
	
	mux2_1_64b mux6(.out(nextpc), .i0(nextpctemp), .i1(Da), .sel(Jump)); // MUX 6 (JUMP?? For BR instruction)
		
	// ---------------------<< CONTROL UNIT >>------------------------
	// Changes control signals based on opcode
	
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
				BrTaken = (storedFlags[1] != storedFlags[2]); 
				RegWrite = 0; 
				MemWrite = 0; 
				Link = 0; 
				MemRead = 0;
				Jump = 0; // B.cond / B.LT
			end
			11'b11010110000: begin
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
				BrTaken = (ALUout == 0); 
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

module CPU_tb();

	logic clk;
	logic reset;
	
	parameter ClockDelay = 5000000;
	
	CPU dut (.clk(clk), .reset(reset));
	
	initial begin // Set up the clock
		clk <= 0;
		forever #(ClockDelay/2) clk <= ~clk;
	end 
	
	initial begin
		reset = 1; @(posedge clk); 
		reset = 0; repeat(50) @(posedge clk);
		
		$stop;		
	end
endmodule	
