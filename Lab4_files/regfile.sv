// TOP LEVEL REG FILE
module regfile(ReadData1, ReadData2, WriteData, ReadRegister1, 
					ReadRegister2, WriteRegister, RegWrite, clk);
	input logic	[4:0] 	ReadRegister1, ReadRegister2, WriteRegister;
	input logic [63:0]	WriteData;
	input logic 			RegWrite, clk;
	output logic [63:0]	ReadData1, ReadData2;
	
	logic reset;
	assign reset = 1'b0;
	
	// 5:32 decoder
	logic [31:0] decout;
	dec5_32 decode(.out(decout), .in(WriteRegister), .en(RegWrite));
	
	// 32 32x64 registers
	logic [31:0][63:0] regout;
	generate 
	genvar i;
	for(i=0; i<31; i++) begin: I
		readreg_negedge read(.enable(decout[i]), .reset(reset), .clock(clk), .WriteData(WriteData), .out(regout[i]));
	end
	endgenerate
	// hardcode reg 31 to zero
	
	//assign regout[31] = 64'b0;

	readreg_negedge zero(.enable(1'b1), .reset(reset), .clock(clk), .WriteData(64'b0), .out(regout[31]));
	
	// shifted regout
	logic [63:0][31:0]shifted;
	generate
	genvar n;
	for(n=0; n<64; n++) begin: N
		genvar p;
		for(p=0; p<32; p++) begin: P 
			assign shifted[n][p] = regout[p][n];
		end
	end 
	endgenerate
	
	// 2 big multiplexer blocks (64x32:1)
	generate 
	genvar j;
	for(j=0; j<64; j++) begin: J
		mux32_1 one(.out(ReadData1[j]), .in(shifted[j]), .sel(ReadRegister1));
	end
	endgenerate
	
	generate 
	genvar l;
	for(l=0; l<64; l++) begin: L
		mux32_1 two(.out(ReadData2[l]), .in(shifted[l]), .sel(ReadRegister2));
	end
	endgenerate
endmodule
