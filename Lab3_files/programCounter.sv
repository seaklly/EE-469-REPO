// IN: pc_in (next calculated program counter... could be pc + 4, pc +- num * 4, or target branch)
// OUT: pc_out (updated pc counter)

module programCounter(pc_out, pc_in, reset, clk);
   input logic[63:0] pc_in;
	input logic clk, reset;
	output logic [63:0] pc_out;
	
	// Writing program counter with a register
	readreg pc(.enable(1'b1), .reset(reset), .clock(clk), .WriteData(pc_in), .out(pc_out));
	
endmodule
