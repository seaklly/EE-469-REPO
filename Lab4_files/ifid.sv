module ifid(instructionin, pcplus4in, pcin, instructionout, pcplus4out, pcout, enable, reset, clock);
	input logic[63:0] pcplus4in, pcin;
	input logic[31:0] instructionin; 
	input logic enable, reset, clock;
	output logic[63:0] pcplus4out, pcout;
	output logic[31:0] instructionout; 
	
	readreg pc(enable, reset, clock, pcin, pcout);
	readreg pc4(enable, reset, clock, pcplus4in, pcplus4out);
	readregparam #(.size(32)) instr(enable, reset, clock, instructionin, instructionout);
	
endmodule
