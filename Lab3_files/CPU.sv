module CPU();
	logic[63:0] address;
	logic[31:0] instruction;
	
	//command addresses
	always_comb begin
		
	end
	
	assign address = 0;
	instructmem instruction(.address(address), .instruction(instruction), .clk(clk));
	regfile reggy(.ReadData1(), .ReadData2(), .WriteData(), .ReadRegister1(), 
					.ReadRegister2(), .WriteRegister(), .RegWrite(), .clk(clk));
	programCounter pc(.current(), .condAd(), .brAd(), .condbr(), .branch(), .address()
					.neg1(), .zero1(), .over1(), .carry1(), .neg2(), .zero2(), .over2(), .carry2());
	
	//use casex so can put do not cares
	casex begin
		//ADD
		//SUB
		//LDUR
		//STUR
		//B
		//CBZ
	end

endmodule
