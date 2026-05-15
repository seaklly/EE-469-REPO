module memwb(wbin, datain, regin1, regin2, enable, reset, clock, wbout, Dout, regout1, regout2);
	input logic[63:0] wbin, datain, regin1, regin2;
	input logic enable, reset, clock;
	output logic[63:0] wbout, Dout, regout1, regout2;
	
	readreg wb(enable, reset, clock, wbin, wbout);
	readreg data(enable, reset, clock, datain, Dout);
	readreg reg1(enable, reset, clock, regin1, regout1);
	readregparam #(.size(5)) reg2(enable, reset, clock, regin2, regout2);
	
endmodule
