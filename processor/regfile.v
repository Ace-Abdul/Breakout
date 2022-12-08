module regfile(
	clock, ctrl_writeEnable, ctrl_reset, ctrl_writeReg,
	ctrl_readRegA, ctrl_readRegB, data_writeReg, data_readRegA,
	data_readRegB, reg1, reg2, reg5, reg20, reg22, VGAready, paddlex, paddley, brickimp, topbrickimp, bottombrickimp, leftbrickimp, rightbrickimp);
	
	input clock, ctrl_writeEnable, ctrl_reset;
	input [4:0] ctrl_writeReg, ctrl_readRegA, ctrl_readRegB;
	input [31:0] data_writeReg, VGAready, paddlex, paddley, brickimp, topbrickimp, bottombrickimp, leftbrickimp, rightbrickimp;
	output [31:0] data_readRegA, data_readRegB, reg1, reg2, reg5, reg20, reg22;

    wire is_in1, is_vga1, is_px1, is_py1, is_bi1, is_tbi1, is_bbi1, is_lbi1, is_rbi1, is_in2, is_vga2, is_px2, is_py2, is_bi2, is_tbi2, is_bbi2, is_lbi2, is_rbi2;
    wire [31:0] data_readRegAint, data_readRegAint2, data_readRegAint3, data_readRegAint4, data_readRegAint5, data_readRegAint6, data_readRegAint7, data_readRegBint, data_readRegBint2, data_readRegBint3, data_readRegBint4, data_readRegBint5, data_readRegBint6, data_readRegBint7;
    
	reg[31:0] registers[31:0];

	integer count;
	initial begin
		for (count=0; count<32; count=count+1)
			registers[count] <= 0;
	end

	integer i;
	always @(posedge clock or posedge ctrl_reset)
	begin
		if(ctrl_reset)
			begin
				for(i = 0; i < 32; i = i + 1)
					begin
						registers[i] <= 32'd0;
					end
			end
		else
			if(ctrl_writeEnable && ctrl_writeReg != 5'd0)
				registers[ctrl_writeReg] <= data_writeReg;		
	end
	assign is_vga1 = (ctrl_readRegA == 11 ) ? 1'b1: 1'b0;
	assign is_px1 = (ctrl_readRegA == 12 ) ? 1'b1: 1'b0;
	assign is_py1 = (ctrl_readRegA == 13 ) ? 1'b1: 1'b0;
	assign is_bi1 = (ctrl_readRegA == 14 ) ? 1'b1: 1'b0;
	assign is_tbi1 = (ctrl_readRegA == 15 ) ? 1'b1: 1'b0;
	assign is_bbi1 = (ctrl_readRegA == 16 ) ? 1'b1: 1'b0;
	assign is_lbi1 = (ctrl_readRegA == 17 ) ? 1'b1: 1'b0;
	assign is_rbi1 = (ctrl_readRegA == 18 ) ? 1'b1: 1'b0;
	or get_is_in1(is_in1, is_vga1, is_px1, is_py1, is_bi1, is_tbi1, is_bbi1, is_lbi1, is_rbi1);
    assign data_readRegAint = is_in1 ? rightbrickimp : registers[ctrl_readRegA];
    assign data_readRegAint2 = is_vga1 ? VGAready : data_readRegAint;
    assign data_readRegAint3 = is_px1 ? paddlex : data_readRegAint2;
    assign data_readRegAint4 = is_py1 ? paddley : data_readRegAint3;
    assign data_readRegAint5 = is_bi1 ? brickimp : data_readRegAint4;
    assign data_readRegAint6 = is_tbi1 ? topbrickimp : data_readRegAint5;
    assign data_readRegAint7 = is_bbi1 ? bottombrickimp : data_readRegAint6;
    assign data_readRegA = is_lbi1 ? leftbrickimp : data_readRegAint7;
    
    assign is_vga2 = (ctrl_readRegB == 11 ) ? 1'b1: 1'b0;
	assign is_px2 = (ctrl_readRegB == 12 ) ? 1'b1: 1'b0;
	assign is_py2 = (ctrl_readRegB == 13 ) ? 1'b1: 1'b0;
	assign is_bi2 = (ctrl_readRegB == 14 ) ? 1'b1: 1'b0;
	assign is_tbi2 = (ctrl_readRegB == 15 ) ? 1'b1: 1'b0;
	assign is_bbi2 = (ctrl_readRegB == 16 ) ? 1'b1: 1'b0;
	assign is_lbi2 = (ctrl_readRegB == 17 ) ? 1'b1: 1'b0;
	assign is_lbi2 = (ctrl_readRegB == 17 ) ? 1'b1: 1'b0;
	assign is_rbi2 = (ctrl_readRegB == 18 ) ? 1'b1: 1'b0;
	or get_is_in2(is_in2, is_vga2, is_px2, is_py2, is_bi2, is_tbi2, is_bbi2, is_lbi2, is_rbi2);
    assign data_readRegBint = is_in2 ? rightbrickimp : registers[ctrl_readRegB];
    assign data_readRegBint2 = is_vga2 ? VGAready : data_readRegBint;
    assign data_readRegBint3 = is_px2 ? paddlex : data_readRegBint2;
    assign data_readRegBint4 = is_py2 ? paddley : data_readRegBint3;
    assign data_readRegBint5 = is_bi2 ? brickimp : data_readRegBint4;
    assign data_readRegBint6 = is_tbi2 ? topbrickimp : data_readRegBint5;
    assign data_readRegBint7 = is_bbi2 ? bottombrickimp : data_readRegBint6;
    assign data_readRegB = is_lbi2 ? leftbrickimp : data_readRegBint7;
	

	assign reg1 = registers[1];
	assign reg2 = registers[2];
	assign reg5 = registers[5];
	assign reg20 = registers[20];
	assign reg22 = registers[22];
	
endmodule
