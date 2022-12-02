module fd_register(pcin, irin, clk, reset, in_enable, out_enable, pcout, irout);
	input[31:0] pcin, irin;
	input clk, in_enable, out_enable, reset;
	output[31:0] pcout, irout;
	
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
endmodule