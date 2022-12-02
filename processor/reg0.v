module reg0 (out_enableA, out_enableB, outA, outB);
	input out_enableA, out_enableB;
	output[31:0] outA, outB;
	
	mux_2 do_i_outputA(outA[31:0], out_enableA, 32'bzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzz, 32'b00000000000000000000000000000000);
	mux_2 do_i_outputB(outB[31:0], out_enableB, 32'bzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzz, 32'b00000000000000000000000000000000);

endmodule