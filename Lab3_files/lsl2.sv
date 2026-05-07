module lsl2(in, out);
	input logic [63:0] in;
	input logic [63:0] out;
	
	out = {in[61:0] , 2'b00} ;
	
endmodule
