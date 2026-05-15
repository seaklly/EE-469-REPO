module exmem(wbin, memin, aluin, fwdmuxin, Rd, enable, reset, clock, wbout, memout, aluout, muxout, Dout);
	input logic[63:0] wbin, memin, aluin, fwdmuxin, Rd;
	input logic enable, reset, clock;
	output logic[63:0] wbout, memout, aluout, muxout, Dout;
	
	readreg wb(enable, reset, clock, wbin, wbout);
	readreg mem(enable, reset, clock, memin, memout);
	readreg alu(enable, reset, clock, aluin, aluout);
	readreg musx(enable, reset, clock, fwdmuxin, muxout);
	readregparam #(.size(5)) rd(enable, reset, clock, Rd, Dout);
	
endmodule
