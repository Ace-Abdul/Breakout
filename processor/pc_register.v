module pc_register(in, clk, reset, in_enable, out_enable, out);
	input[31:0] in;
	input clk, in_enable, out_enable, reset;
	output[31:0] out;
	
	genvar i;
	generate
		for (i=0; i<32; i=i+1) begin: loop1
			dff_tri_state_proc a_dff(.d(in[i]), .clk(clk), .clr(reset), .in_enable(in_enable), .out_enable(out_enable), .out(out[i]));
		end
	endgenerate
endmodule