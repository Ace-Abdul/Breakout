module xm_register(oin, bin, irin, clk, reset, in_enable, out_enable, oout, bout, irout);
	input[31:0] oin, bin, irin;
	input clk, in_enable, out_enable, reset;
	output[31:0] oout, bout, irout;

	genvar j;
	generate
		for (j=0; j<32; j=j+1) begin: loop2
			dff_tri_state_proc a_dff1(.d(irin[j]), .clk(clk), .clr(reset), .in_enable(in_enable), .out_enable(out_enable), .out(irout[j]));
		end
	endgenerate
	genvar k;
	generate
		for (k=0; k<32; k=k+1) begin: loop3
			dff_tri_state_proc a_dff2(.d(oin[k]), .clk(clk), .clr(reset), .in_enable(in_enable), .out_enable(out_enable), .out(oout[k]));
		end
	endgenerate
	genvar l;
	generate
		for (l=0; l<32; l=l+1) begin: loop4
			dff_tri_state_proc a_dff3(.d(bin[l]), .clk(clk), .clr(reset), .in_enable(in_enable), .out_enable(out_enable), .out(bout[l]));
		end
	endgenerate
endmodule