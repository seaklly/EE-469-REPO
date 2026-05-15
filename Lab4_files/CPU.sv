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
	
	assign Rd = pipeinstr[4:0]; // destination
	assign Rn = pipeinstr[9:5]; // first
	assign Rm = pipeinstr[20:16]; // second
		
	// IMMEDIATE Inputs
	logic [8:0] imm9;
	logic [11:0] imm12;
	logic [18:0] imm19;
	logic [25:0] imm26;
	
	assign imm9 = pipeinstr[20:12]; // For D type STUR & LDUR
	assign imm12 = pipeinstr[21:10]; // For I type ADDI
	assign imm19 = pipeinstr[23:5]; // For CB type CBZ / B.LT
	assign imm26 = pipeinstr[25:0]; // For B type B unconditional
	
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
	
	datamem datamemory(.address(memout2), .write_enable(MemWrite), .read_enable(MemRead), .write_data(muxout), .clk(clk),
	.xfer_size(4'd8), .read_data(Dout)); // DATA MEMORY
	
	mux2_1_64b mux3(.out(Muxout), .i0(dout), .i1(regout1), .sel(MemToReg)); // MUX 3
	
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
	
	mux2_1_64b mux6(.out(nextpc), .i0(nextpctemp), .i1(Db), .sel(Jump)); // MUX 6 (JUMP?? For BR instruction)
		
	// ---------------------<< CONTROL UNIT >>------------------------
	// Changes control signals based on opcode
	
	control controlunit(.instruction(pipeinstr), .Reg2Loc(Reg2Loc), .MemToReg(MemToReg), .ALUSrc(ALUSrc), .RegWrite(RegWrite), .MemWrite(MemWrite), 
	.MemRead(MemRead), .BrTaken(BrTaken), .UncondBr(UncondBr), .ALUop(ALUop), .IType(IType), .SType(SType), .Jump(Jump), .Link(Link), .storedFlags(storedFlags), .ALUout(ALUouts));

	
	
	//pipelining 
	logic[31:0] pipeinstr;
	logic[63:0] wbout, memout, exout, daout, dbout, wbout2, memout2, aluout, muxout, wbfwd, dout, regout1;
	logic[4:0] rnout, rmout, rdout, rdout2, regout2;
	//TODO!!!!!!! HDU enable input, MUX & fwdmux for muxin & fwdmuxin
	ifrf(.instruction(instruction), .enable(pipeEnable), .reset(reset), .clock(clock), .instrout(pipeinstr));
	rfex(.muxin(), .Da(Da), .Db(Db), .Rn(Rn), .Rm(Rm), .Rd(Rd), .enable(enable), .reset(reset), .clock(clock), .wbout(wbout), .memout(memout), 
	.exout(exout), .Aout(daout), .Bout(dbout), .Nout(rnout), .Mout(rmout), .Dout(rdout));
	
	exmem(.wbin(wbout), .memin(memout), .aluin(ALUout), .fwdmuxin(), .Rd(rdout), .enable(enable), .reset(reset), .clock(clock), .wbout(wbout2), 
	.memout(memout2), .aluout(aluout), .muxout(muxout), .Dout(rdout2));
	
	memwb(.wbin(wbout2), .datain(Dout), .regin1(aluout), .regin2(rdout2), .enable(enable), .reset(reset), .clock(clock), .wbout(wbfwd), .Dout(dout), .regout1(regout1), .regout2(regout2));
	
	
	logic[1:0] ForwardA, ForwardB;
	logic muxSel, pipeEnable;
	logic[63:0] PCWrite;
	forwardingunit fah(.Rn(rnout), .Rm(rmout), .Rdpipe(rdout2), .Rdpipe2(regout2), .Wb(wbout2), .Wb2(wbfwd), .ForwardA(ForwardA), .ForwardB(ForwardB));
	hdu beepbeep(.MemReadpipe(memout), .muxSel(muxSel), .pipeEnable(pipeEnable), .PCWrite(PCWrite));
	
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
		reset = 0; repeat(700) @(posedge clk);
		
		$stop;		
	end
endmodule	
