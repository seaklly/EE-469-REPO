module zeroforwarding(Rd, IDEXRd, EXMEMRd, MEMWBRd, ForwardDb);
    input logic[4:0] Rd, IDEXRd, EXMEMRd, MEMWBRd;
    output logic [1:0] ForwardDb;

	always_comb begin
		if  ((IDEXRd != 5'b11111) && (IDEXRd == Rd)) ForwardDb = 2'b11;
		else if  ((EXMEMRd != 5'b11111) && (EXMEMRd == Rd)) ForwardDb = 2'b10;
		else if ((MEMWBRd != 5'b11111) && (MEMWBRd == Rd)) ForwardDb = 2'b01;
		else ForwardDb = 2'b00;
		
	end
	 

endmodule
