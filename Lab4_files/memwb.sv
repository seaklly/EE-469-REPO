module memwb(WB_in, WB_out, Rd_in, Rd_out, ALUresult_in, ALUresult_out, D_in, D_out, pcplus4_in, pcplus4_out, enable, reset, clock);
	input logic[63:0] ALUresult_in, D_in, pcplus4_in;
	input logic [4:0] Rd_in;
	input logic [2:0] WB_in;
	input logic enable, reset, clock;
	
	output logic[63:0] ALUresult_out, D_out, pcplus4_out;
	output logic [4:0] Rd_out;
	output logic [2:0] WB_out;

	readreg d(enable, reset, clock, D_in, D_out);
	
	readreg alu(enable, reset, clock, ALUresult_in, ALUresult_out);

	readregparam #(.size(5)) rd(enable, reset, clock, Rd_in, Rd_out);

	readregparam #(.size(3)) wb(enable, reset, clock, WB_in, WB_out);
	
	readreg pc4(enable, reset, clock, pcplus4_in, pcplus4_out);
endmodule
