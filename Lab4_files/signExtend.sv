//can pass in size by calling signExtend #(size)(.in(), .out());
module signExtend #(parameter size=1)(in, out);
	input logic[(size-1):0] in;
	logic signBit;
	output logic[63:0] out;
	
	assign signBit = in[(size-1)];
	generate 
	genvar i;
	for(i=0; i<size; i++) begin: I
		assign out[i] = in[i];
	end
	endgenerate
	generate 
	genvar j;
	for(j=size; j<64; j++) begin: J
		assign out[j] = signBit;
	end
	endgenerate
	
endmodule
