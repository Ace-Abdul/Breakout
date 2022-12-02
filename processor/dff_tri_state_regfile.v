module dff_tri_state_regfile(d, clk, clr, in_enable, out_enableA, out_enableB, out_enable1, out_enable2, out_enable20, out_enable22, outA, outB, out1, out2, out20, out22);
	input d, clk, clr, in_enable, out_enableA, out_enableB, out_enable1, out_enable2, out_enable20, out_enable22;
	output outA, outB, out1, out2, out20, out22;
	wire q;

	dffe_ref a_diff(.q(q), .d(d), .clk(clk), .en(in_enable), .clr(clr));
	mux_2_single_bit nameA(outA, out_enableA, 1'bz, q);
	mux_2_single_bit nameB(outB, out_enableB, 1'bz, q);
	mux_2_single_bit name1(out1, out_enable1, 1'bz, q);
	mux_2_single_bit name2(out2, out_enable2, 1'bz, q);
	mux_2_single_bit name20(out20, out_enable20, 1'bz, q);
	mux_2_single_bit name22(out22, out_enable22, 1'bz, q);

endmodule