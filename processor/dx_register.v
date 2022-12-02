module dx_register(pcin, ain, bin, irin, clk, reset, in_enable, out_enable, pcout, aout, bout, irout);
	input[31:0] pcin, ain, bin, irin;
	input clk, in_enable, out_enable, reset;
	output[31:0] pcout, aout, bout, irout;
	
	genvar i;
	generate
		for (i=0; i<32; i=i+1) begin: loop1
			dff_tri_state_proc a_dff1(.d(pcin[i]), .clk(clk), .clr(reset), .in_enable(in_enable), .out_enable(out_enable), .out(pcout[i]));
		end
	endgenerate
	genvar j;
	generate
		for (j=0; j<32; j=j+1) begin: loop2
			dff_tri_state_proc a_dff2(.d(irin[j]), .clk(clk), .clr(reset), .in_enable(in_enable), .out_enable(out_enable), .out(irout[j]));
		end
	endgenerate
	genvar k;
	generate
		for (k=0; k<32; k=k+1) begin: loop3
			dff_tri_state_proc a_dff3(.d(ain[k]), .clk(clk), .clr(reset), .in_enable(in_enable), .out_enable(out_enable), .out(aout[k]));
		end
	endgenerate
	genvar l;
	generate
		for (l=0; l<32; l=l+1) begin: loop4
			dff_tri_state_proc a_dff4(.d(bin[l]), .clk(clk), .clr(reset), .in_enable(in_enable), .out_enable(out_enable), .out(bout[l]));
		end
	endgenerate
endmodule