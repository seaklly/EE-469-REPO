module idex(WB_in, WB_out, MEM_in, MEM_out, EX_in, EX_out, Da_in, Da_out, Db_in, Db_out, imm9SE_in, imm9SE_out, imm12SE_out, imm12SE_in, Rd_in, Rd_out,
Rm_in, Rm_out, Rn_in, Rn_out, pcplus4_in, pcplus4_out, enable, reset, clock);
	input logic[63:0] Da_in, Db_in, imm9SE_in, imm12SE_in, pcplus4_in;
	input logic [4:0] Rd_in, Rm_in, Rn_in;
	input logic [5:0] EX_in;
	input logic [2:0] WB_in;
	input logic [1:0] MEM_in;
	input logic enable, reset, clock;
	
	output logic[63:0] Da_out, Db_out, imm9SE_out, imm12SE_out, pcplus4_out;
	output logic [4:0] Rd_out, Rm_out, Rn_out;
	output logic [2:0] WB_out;
	output logic [5:0] EX_out;
	output logic [1:0] MEM_out;
	
	readreg da(enable, reset, clock, Da_in, Da_out);
	readreg db(enable, reset, clock, Db_in, Db_out);
	
	readreg imm9(enable, reset, clock, imm9SE_in, imm9SE_out);
	readreg imm12(enable, reset, clock, imm12SE_in, imm12SE_out);


	readregparam #(.size(5)) rn(enable, reset, clock, Rn_in, Rn_out);
	readregparam #(.size(5)) rm(enable, reset, clock, Rm_in, Rm_out);
	readregparam #(.size(5)) rd(enable, reset, clock, Rd_in, Rd_out);
	
	readregparam #(.size(3)) wb(enable, reset, clock, WB_in, WB_out);
	readregparam #(.size(6)) ex(enable, reset, clock, EX_in, EX_out);
	
	readregparam #(.size(2)) mem(enable, reset, clock, MEM_in, MEM_out);

	readreg pc4(enable, reset, clock, pcplus4_in, pcplus4_out);
endmodule
