module dff_tri_state(d, clk, clr, in_enable, out_enable, out);
	input d, clk, clr, in_enable, out_enable;
	output out;
	dffe_ref a_diff(.q(out), .d(d), .clk(clk), .en(in_enable), .clr(clr));

endmodule