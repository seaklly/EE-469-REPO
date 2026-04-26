module CPU();
	logic[63:0] address;
	logic[31:0] instruction;
	
	//command addresses
	always_comb begin
		
	end
	
	assign address = 0;
	instructmem instruction(.address(address), .instruction(instruction), .clk(clk));
	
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
