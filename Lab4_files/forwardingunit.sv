module forwardingunit(IDEXRn, IDEXRm, EXMEMRd, MEMWBRd, MEMWBRegWrite, EXMEMRegWrite, ForwardA, ForwardB, IType);
    input logic[4:0] IDEXRn, IDEXRm, EXMEMRd, MEMWBRd;
    output logic [1:0] ForwardA, ForwardB;
	 input logic MEMWBRegWrite, EXMEMRegWrite, IType;

	always_comb begin
		if  ((EXMEMRegWrite) && (EXMEMRd != 5'b11111) && (EXMEMRd == IDEXRn)) ForwardA = 2'b10;
		else if ((MEMWBRegWrite) && (MEMWBRd != 5'b11111) && (MEMWBRd == IDEXRn)) ForwardA = 2'b01;
		else ForwardA = 2'b00;
		
		if  ((EXMEMRegWrite) && (EXMEMRd != 5'b11111) && (EXMEMRd == IDEXRm) && !(IType)) ForwardB = 2'b10;
		else if ((MEMWBRegWrite) && (MEMWBRd != 5'b11111) && (MEMWBRd == IDEXRm) && !(IType)) ForwardB = 2'b01;
		else ForwardB = 2'b00;
	end
	 

endmodule
