module rfex(muxin, Da, Db, Rn, Rm, Rd, enable, reset, clock, wbout, memout, exout, Aout, Bout, Nout, Mout, Dout);
	input logic[63:0] muxin, Da, Db, Rn, Rm, Rd;
	input logic enable, reset, clock;
	output logic[63:0] wbout, memout, exout, Aout, Bout, Nout, Mout, Dout;
	
	readreg wb(enable, reset, clock, muxin, wbout);
	readreg mem(enable, reset, clock, muxin, memout);
	readreg ex(enable, reset, clock, muxin, exout);
	readreg da(enable, reset, clock, Da, Aout);
	readreg db(enable, reset, clock, Db, Bout);
	readregparam #(.size(5)) rn(enable, reset, clock, Rn, Nout);
	readregparam #(.size(5)) rm(enable, reset, clock, Rm, Mout);
	readregparam #(.size(5)) rd(enable, reset, clock, Rd, Dout);
	
endmodule
