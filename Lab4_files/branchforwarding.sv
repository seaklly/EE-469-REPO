module branchforwarding(Rd, IDEXRd, EXMEMRd, MEMWBRd, Jump, ForwardBr);
    input logic[4:0] Rd, IDEXRd, EXMEMRd, MEMWBRd;
    output logic [1:0] ForwardBr;
	 input logic Jump;

	always_comb begin
		if  ((Jump) && (IDEXRd != 5'b11111) && (IDEXRd == Rd)) ForwardBr = 2'b11;
		else if  ((Jump) && (EXMEMRd != 5'b11111) && (EXMEMRd == Rd)) ForwardBr = 2'b10;
		else if ((Jump) && (MEMWBRd != 5'b11111) && (MEMWBRd == Rd)) ForwardBr = 2'b01;
		else ForwardBr = 2'b00;
		
	end
	 

endmodule
