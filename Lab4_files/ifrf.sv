module ifrf(instruction, enable, reset, clock, instrout);
	input logic[31:0] instruction;
	input logic enable, reset, clock;
	output logic[31:0] instrout;
	
	readregparam #(.size(32)) instr(enable, reset, clock, instruction, instrout);
	
endmodule
