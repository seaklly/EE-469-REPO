`timescale 1ps/1ps

// PIPELINED CPU <3 PROGRAMMED BY SEAN-KELLY KLINKAM & SAMANTHA WOMACK

module CPU(clk, reset);
	
	// INSTRUCTION
	logic [31:0] instruction;
	logic [31:0] IFID_instruction;
	
	input logic clk, reset;
	
	// CONTROL SIGNALS!
	logic ALUSrc, MemWrite, RegWrite, MemToReg, Reg2Loc, BrTaken, UncondBr; 
	logic IType, Jump, SType, MemRead, Link;
	logic [2:0] ALUop;
		
	// REGISTER Inputs
	logic [4:0] Rd, Rn, Rm;
	
	assign Rd = IFID_instruction[4:0]; // destination
	assign Rn = IFID_instruction[9:5]; // first
	assign Rm = IFID_instruction[20:16]; // second
		
	// IMMEDIATE Inputs
	logic [8:0] imm9;
	logic [11:0] imm12;
	logic [18:0] imm19;
	logic [25:0] imm26;
	
	assign imm9 = IFID_instruction[20:12]; // For D type STUR & LDUR
	assign imm12 = IFID_instruction[21:10]; // For I type ADDI
	assign imm19 = IFID_instruction[23:5]; // For CB type CBZ / B.LT
	assign imm26 = IFID_instruction[25:0]; // For B type B unconditional
	
	// -------------- << WIRING EVERYTHING TOGETHER >> ----------------
	
	// intermediate wires (written in green labels on design)
	logic [63:0] Da, Db, imm9SE, imm12SE, immOUT, ALUin2, ALUout, Dout, Muxout, LinkMuxOut1; // Main
	logic [4:0] Ab, LinkMuxOut2;
	logic [63:0] imm19SE, imm26SE, Addrout, Addr4, AddrTarget, pcPlus4, pc, nextpc, nextpctemp; // PC counter
	// ALU flags
	logic ALUNegative, ALUZero, ALUOverflow, ALUCarryOut;
	// STORED flags (these update after s type instruction)
	logic [3:0] storedFlags; // ORDER: [carryout, overflow, negative, zero]
	
	
	// PIPELINING AND PIPELINE REGISTERS
	// WB [MemToReg , Link , RegWrite]
	// MEM [MemWrite , MemRead]
	// EX [Stype, ALUop , ALUSrc, Itype]
	logic [63:0] IDEX_Da, IDEX_Db, IDEX_imm9SE, IDEX_imm12SE, EXMEM_ALUresult, EXMEM_Db, MEMWB_ALUresult, MEMWB_Dout, IFID_pcplus4,
	IDEX_pcplus4, EXMEM_pcplus4, MEMWB_pcplus4, IFID_pc, ForwardMuxAout, ForwardMuxBout, ForBr, ForDb, SelectedDin;
	logic [4:0] IDEX_Rd, IDEX_Rm, IDEX_Rn, EXMEM_Rd, MEMWB_Rd;
	logic [2:0] IDEX_WB, EXMEM_WB, MEMWB_WB;
	logic [5:0] IDEX_EX;
	logic [1:0] IDEX_MEM, EXMEM_MEM;
	logic SelectedNeg, SelectedOverflow;
	
	// FORWARDING
	logic[1:0] ForwardA, ForwardB, ForwardBr, ForwardDb;
	
	// MAIN MODULES
	mux2_1_5b mux1(.out(Ab), .i0(Rd), .i1(Rm), .sel(Reg2Loc)); // MUX 1
	
	mux2_1_64b muxlink1(.out(LinkMuxOut1), .i0(Muxout), .i1(MEMWB_pcplus4), .sel(MEMWB_WB[1])); // MUX LINK 1
	
	mux2_1_5b muxlink2(.out(LinkMuxOut2), .i0(MEMWB_Rd), .i1(5'b11110), .sel(MEMWB_WB[1])); // MUX LINK 2
	
	logic neg_clk;
	not #(50) (neg_clk, clk);
	
	regfile registerfile(.ReadData1(Da), .ReadData2(Db), .WriteData(LinkMuxOut1), 
	.ReadRegister1(Rn), .ReadRegister2(Ab), .WriteRegister(LinkMuxOut2), .RegWrite(MEMWB_WB[0]), .clk(neg_clk)); // REGISTER FILE
	
	mux2_1_64b mux2(.out(ALUin2), .i0(IDEX_Db), .i1(immOUT), .sel(IDEX_EX[1])); // MUX 2 ALU SRC sel
	
	signExtend #(.size(9)) SE1 (.in(imm9), .out(imm9SE)); // Sign Extender 1
	signExtend #(.size(12)) SE2 (.in(imm12), .out(imm12SE)); // Sign Extender 2
	
	mux2_1_64b muxI(.out(immOUT), .i0(IDEX_imm9SE), .i1(IDEX_imm12SE), .sel(IDEX_EX[0])); // MUX I (forgot ab this one lol)
	
	alu alu1(.A(ForwardMuxAout), .B(ForwardMuxBout), .cntrl(IDEX_EX[4:2]), .result(ALUout), .negative(ALUNegative), .zero(ALUZero), 
	.overflow(ALUOverflow), .carry_out(ALUCarryOut)); // ALU
	
	flagStorage flagstore(.enable(IDEX_EX[5]), .reset(reset), .clock(clk), 
	.WriteData({ALUCarryOut , ALUOverflow, ALUNegative, ALUZero}), .out(storedFlags)); // FLAG STORAGE (FOR S TYPE)
	
	datamem datamemory(.address(EXMEM_ALUresult), .write_enable(EXMEM_MEM[1]), .read_enable(EXMEM_MEM[0]), .write_data(SelectedDin), .clk(clk),
	.xfer_size(4'd8), .read_data(Dout)); // DATA MEMORY
	
	mux2_1_64b mux3(.out(Muxout), .i0(MEMWB_ALUresult), .i1(MEMWB_Dout), .sel(MEMWB_WB[2])); // MUX 3
	
	// PC MODULES
	programCounter prgmcntr(.pc_out(pc), .pc_in(nextpc), .reset(reset), .clk(clk)); // PROGRAM COUNTER
	
	instructmem instrmem(.address(pc), .instruction(instruction), .clk(clk)); // INSTRUCTION MEMORY
	
	signExtend #(.size(19)) SE3 (.in(imm19), .out(imm19SE)); // Sign Extender 3
	signExtend #(.size(26)) SE4 (.in(imm26), .out(imm26SE)); // Sign Extender 4
	
	mux2_1_64b mux4(.out(Addrout), .i0(imm19SE), .i1(imm26SE), .sel(UncondBr)); // MUX 4
	
	lsl2 mul4(.in(Addrout), .out(Addr4)); // Left Shift By 2 (Multiply Relative Addresses by 4)
	
	alu adder1(.A(pc), .B(64'd4), .cntrl(3'b010), .result(pcPlus4), .negative(), .zero(), 
	.overflow(), .carry_out()); // ADDER 1 to make PC + 4
	
	alu adder2(.A(IFID_pc), .B(Addr4), .cntrl(3'b010), .result(AddrTarget), .negative(), .zero(), 
	.overflow(), .carry_out()); // ADDER 2 to make PC + (branch amount)*4
	
	mux2_1_64b mux5(.out(nextpctemp), .i0(pcPlus4), .i1(AddrTarget), .sel(BrTaken)); // MUX 5
	
	mux2_1_64b mux6(.out(nextpc), .i0(nextpctemp), .i1(ForBr), .sel(Jump)); // MUX 6 (JUMP?? For BR instruction)
		
	// ---------------------<< CONTROL UNIT >>------------------------
	// Changes control signals based on opcode
	
	control controlunit(.instruction(IFID_instruction), .Reg2Loc(Reg2Loc), .MemToReg(MemToReg), .ALUSrc(ALUSrc), .RegWrite(RegWrite), .MemWrite(MemWrite), 
	.MemRead(MemRead), .BrTaken(BrTaken), .UncondBr(UncondBr), .ALUop(ALUop), .IType(IType), .SType(SType), .Jump(Jump), .Link(Link), .storedFlags(storedFlags), .ALUout(ALUout), 
	.Neg(SelectedNeg), .Overflow(SelectedOverflow), .aluZero(ALUZero), .Db(ForDb));

	
	
	
	
	// IFID
	ifid ifidreg(.instructionin(instruction), .pcplus4in(pcPlus4), .pcin(pc), .instructionout(IFID_instruction), 
	.pcplus4out(IFID_pcplus4), .pcout(IFID_pc), .enable(1'b1), .reset(1'b0), .clock(clk));
	
	// IDEX
	idex idexreg(.WB_in({MemToReg, Link, RegWrite}), .WB_out(IDEX_WB), .MEM_in({MemWrite, MemRead}), .MEM_out(IDEX_MEM), 
	.EX_in({SType, ALUop, ALUSrc, IType}), .EX_out(IDEX_EX), .Da_in(Da), .Da_out(IDEX_Da), .Db_in(Db), .Db_out(IDEX_Db), 
	.imm9SE_in(imm9SE), .imm9SE_out(IDEX_imm9SE), .imm12SE_out(IDEX_imm12SE), .imm12SE_in(imm12SE), .Rd_in(Rd), .Rd_out(IDEX_Rd),
	.Rm_in(Rm), .Rm_out(IDEX_Rm), .Rn_in(Rn), .Rn_out(IDEX_Rn), .pcplus4_in(IFID_pcplus4), .pcplus4_out(IDEX_pcplus4), 
	.enable(1'b1), .reset(1'b0), .clock(clk));
	
	// EXMEM
	exmem exmemreg(.WB_in(IDEX_WB), .WB_out(EXMEM_WB), .MEM_in(IDEX_MEM), .MEM_out(EXMEM_MEM), .Rd_in(IDEX_Rd), .Rd_out(EXMEM_Rd), 
	.ALUresult_in(ALUout), .ALUresult_out(EXMEM_ALUresult), .Db_in(IDEX_Db), .Db_out(EXMEM_Db), .pcplus4_in(IDEX_pcplus4), .pcplus4_out(EXMEM_pcplus4), 
	.enable(1'b1), .reset(1'b0), .clock(clk));
	
	// MEMWB
	memwb memwbreg(.WB_in(EXMEM_WB), .WB_out(MEMWB_WB), .Rd_in(EXMEM_Rd), .Rd_out(MEMWB_Rd), .ALUresult_in(EXMEM_ALUresult), 
	.ALUresult_out(MEMWB_ALUresult), .D_in(Dout), .D_out(MEMWB_Dout), .pcplus4_in(EXMEM_pcplus4), .pcplus4_out(MEMWB_pcplus4), 
	.enable(1'b1), .reset(1'b0), .clock(clk));
	
	// FORWARDING UNIT
	forwardingunit fwdunt(.IDEXRn(IDEX_Rn), .IDEXRm(IDEX_Rm), .EXMEMRd(EXMEM_Rd), .MEMWBRd(MEMWB_Rd), 
	.MEMWBRegWrite(MEMWB_WB[0]), .EXMEMRegWrite(EXMEM_WB[0]), .ForwardA(ForwardA), .ForwardB(ForwardB), .IType(IDEX_EX[0]));
	
	branchforwarding brfeer(.Rd(Rd), .IDEXRd(IDEX_Rd), .EXMEMRd(EXMEM_Rd), .MEMWBRd(MEMWB_Rd), .Jump(Jump), .ForwardBr(ForwardBr));
	zeroforwarding dbby(.Rd(Rd), .IDEXRd(IDEX_Rd), .EXMEMRd(EXMEM_Rd), .MEMWBRd(MEMWB_Rd), .ForwardDb(ForwardDb));
	
	// FORWARD MUXES
	mux4_1_64b A(.out(ForwardMuxAout), .i00(IDEX_Da), .i01(Muxout), .i10(EXMEM_ALUresult), .i11(64'b0), .sel0(ForwardA[0]), .sel1(ForwardA[1]));
	mux4_1_64b B(.out(ForwardMuxBout), .i00(ALUin2), .i01(Muxout), .i10(EXMEM_ALUresult), .i11(64'b0), .sel0(ForwardB[0]), .sel1(ForwardB[1]));
	mux4_1_64b Br(.out(ForBr), .i00(Db), .i01(Muxout), .i10(EXMEM_ALUresult), .i11(ALUout), .sel0(ForwardBr[0]), .sel1(ForwardBr[1]));
	mux4_1_64b debby(.out(ForDb), .i00(Db), .i01(Muxout), .i10(EXMEM_ALUresult), .i11(ALUout), .sel0(ForwardDb[0]), .sel1(ForwardDb[1]));
	
	mux2_1 muxNeg(.out(SelectedNeg), .i0(storedFlags[1]), .i1(ALUNegative), .sel(IDEX_EX[5]));
	mux2_1 muxOver(.out(SelectedOverflow), .i0(storedFlags[2]), .i1(ALUOverflow), .sel(IDEX_EX[5]));
	mux2_1_64b dinmux(.out(SelectedDin), .i0(EXMEM_Db), .i1(Muxout), .sel(EXMEM_Rd == MEMWB_Rd));
	
endmodule

module CPU_tb();

	logic clk;
	logic reset;
	
	parameter ClockDelay = 500000000;
	
	CPU dut (.clk(clk), .reset(reset));
	
	initial begin // Set up the clock
		clk <= 0;
		forever #(ClockDelay/2) clk <= ~clk;
	end 
	
	initial begin
		reset = 1; @(posedge clk); 
		reset = 0; repeat(850) @(posedge clk);
		
		$stop;		
	end
endmodule	
