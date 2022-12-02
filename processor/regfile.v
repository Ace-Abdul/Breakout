module regfile (
	clock,
	ctrl_writeEnable, ctrl_reset, ctrl_writeReg,
	ctrl_readRegA, ctrl_readRegB, data_writeReg, VGAready, paddlex, paddley, brickimp, topbrickimp, bottombrickimp, leftbrickimp,
	data_readRegA, data_readRegB, data_readReg1, data_readReg2, data_readReg20, data_readReg22
);

	input clock, ctrl_writeEnable, ctrl_reset;
	input [4:0] ctrl_writeReg, ctrl_readRegA, ctrl_readRegB;
	input [31:0] data_writeReg, VGAready, paddlex, paddley, brickimp, topbrickimp, bottombrickimp, leftbrickimp;

	wire[31:0] which_reg_write, which_reg_read1, which_reg_read2, data_readRegAint, data_readRegBint, reg_read1, reg_read2, reg_read20, reg_read22, data_readRegAint2, data_readRegAint3, data_readRegAint4, data_readRegAint5, data_readRegAint6, data_readRegAint7, data_readRegBint2, data_readRegBint3, data_readRegBint4, data_readRegBint5, data_readRegBint6, data_readRegBint7;

	output [31:0] data_readRegA, data_readRegB, data_readReg1, data_readReg2, data_readReg20, data_readReg22;

	decoder32 write_decode(which_reg_write, ctrl_writeReg, ctrl_writeEnable);
	decoder32 read_decode_1(which_reg_read1, ctrl_readRegA, 1'b1);
	decoder32 read_decode_2(which_reg_read2, ctrl_readRegB, 1'b1);
	assign reg_read1 = 32'b00000000000000000000000000000010;
	assign reg_read2 = 32'b00000000000000000000000000000100;
	assign reg_read20 = 32'b00000000000100000000000000000000;
	assign reg_read22 = 32'b00000000010000000000000000000000;

	genvar j;
	generate
		for (j=1; j<32; j=j+1) begin: loop1
			single_register write_and_read_regs(.in(data_writeReg), .clk(clock), .reset(ctrl_reset), .in_enable(which_reg_write[j]), .out_enableA(which_reg_read1[j]), .out_enableB(which_reg_read2[j]), .out_enable1(reg_read1[j]), .out_enable2(reg_read2[j]), .out_enable20(reg_read20[j]), .out_enable22(reg_read22[j]), .outA(data_readRegAint), .outB(data_readRegBint), .out1(data_readReg1), .out2(data_readReg2), .out20(data_readReg20), .out22(data_readReg22));
		end
	endgenerate
	assign data_readRegAint2 = (ctrl_readRegA == 11) ? VGAready : data_readRegAint;
	assign data_readRegAint3 = (ctrl_readRegA == 12) ? paddlex : data_readRegAint2;
	assign data_readRegAint4 = (ctrl_readRegA == 13) ? paddley : data_readRegAint3;
	assign data_readRegAint5 = (ctrl_readRegA == 14) ? brickimp : data_readRegAint4;
	assign data_readRegAint6 = (ctrl_readRegA == 15) ? topbrickimp : data_readRegAint5;
	assign data_readRegAint7 = (ctrl_readRegA == 16) ? bottombrickimp : data_readRegAint6;
	assign data_readRegA = (ctrl_readRegA == 17) ? leftbrickimp : data_readRegAint7;
	
	assign data_readRegBint2 = (ctrl_readRegB == 11) ? VGAready : data_readRegBint;
	assign data_readRegBint3 = (ctrl_readRegB == 12) ? paddlex : data_readRegBint2;
	assign data_readRegBint4 = (ctrl_readRegB == 13) ? paddley : data_readRegBint3;
	assign data_readRegBint5 = (ctrl_readRegB == 14) ? brickimp : data_readRegBint4;
	assign data_readRegBint6 = (ctrl_readRegB == 15) ? topbrickimp : data_readRegBint5;
	assign data_readRegBint7 = (ctrl_readRegB == 16) ? bottombrickimp : data_readRegBint6;
	assign data_readRegB = (ctrl_readRegB == 17) ? leftbrickimp : data_readRegBint7;
	
	reg0 read_0(which_reg_read1[0], which_reg_read2[0], data_readRegA, data_readRegB);

endmodule
