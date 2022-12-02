module large_register(in, clk, reset, in_enable, out_enable, out);
	input[64:0] in;
	input clk, in_enable, out_enable, reset;
	output[64:0] out;
	
	genvar i;
	generate
		for (i=0; i<65; i=i+1) begin: loop1
			dff_tri_state a_dff(.d(in[i]), .clk(clk), .clr(reset), .in_enable(in_enable), .out_enable(out_enable), .out(out[i]));
		end
	endgenerate
endmodule