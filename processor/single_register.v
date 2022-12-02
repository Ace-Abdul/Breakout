module single_register(in, clk, reset, in_enable, out_enableA, out_enableB, out_enable1, out_enable2, out_enable20, out_enable22, outA, outB, out1, out2, out20, out22);
	input[31:0] in;
	input clk, in_enable, out_enableA, out_enableB, out_enable1, out_enable2, out_enable20, out_enable22, reset;
	output[31:0] outA, outB, out1, out2, out20, out22;
	
	genvar i;
	generate
		for (i=0; i<32; i=i+1) begin: loop1
			dff_tri_state_regfile a_dff(.d(in[i]), .clk(clk), .clr(reset), .in_enable(in_enable), .out_enableA(out_enableA), .out_enableB(out_enableB), .out_enable1(out_enable1), .out_enable2(out_enable2), .out_enable20(out_enable20), .out_enable22(out_enable22), .outA(outA[i]), .outB(outB[i]), .out1(out1[i]), .out2(out2[i]), .out20(out20[i]), .out22(out22[i]));
		end
	endgenerate
endmodule