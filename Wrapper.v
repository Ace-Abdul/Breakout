`timescale 1ns / 1ps
/**
 * 
 * READ THIS DESCRIPTION:
 *
 * This is the Wrapper module that will serve as the header file combining your processor, 
 * RegFile and Memory elements together.
 *
 * This file will be used to generate the bitstream to upload to the FPGA.
 * We have provided a sibling file, Wrapper_tb.v so that you can test your processor's functionality.
 * 
 * We will be using our own separate Wrapper_tb.v to test your code. You are allowed to make changes to the Wrapper files 
 * for your own individual testing, but we expect your final processor.v and memory modules to work with the 
 * provided Wrapper interface.
 * 
 * Refer to Lab 5 documents for detailed instructions on how to interface 
 * with the memory elements. Each imem and dmem modules will take 12-bit 
 * addresses and will allow for storing of 32-bit values at each address. 
 * Each memory module should receive a single clock. At which edges, is 
 * purely a design choice (and thereby up to you). 
 * 
 * You must change line 36 to add the memory file of the test you created using the assembler
 * For example, you would add sample inside of the quotes on line 38 after assembling sample.s
 *
 **/

module Wrapper (clock, reset, up, left, down, right, VGA_R, VGA_G, VGA_B, hSync, vSync);
	input clock, reset, up, left, down, right;
	output [3:0] VGA_R, VGA_G, VGA_B;
	output hSync, vSync;
	output reg [7:0]  AN;
	output reg [6:0]  SEG;
	
//VGA wires
	wire [31:0] isActive,isContact;
	wire [31:0] px;	// Paddle x-coordinate
	wire [31:0] py;	// Paddle y-coordinate
	wire ball_x;
	assign ball_x = 1'b0;

//Processor wires
	wire mwe, rwe;
	wire[4:0] rd, rs1, rs2;
	wire[31:0] instAddr, instData, score, 
		rData, regA, regB, reg1, reg2, reg20, reg22, VGAReady, paddlex, paddley, brickimp, topbrickimp, bottombrickimp, leftbrickimp, rightbrickimp,
		memAddr, memDataIn, memDataOut;


	// ADD YOUR MEMORY FILE HERE
	localparam INSTR_FILE = "C:/Users/mrc76/Desktop/Ece350/Processor/Test Files/Assembly Files/final.mem";
	assign score = 64'd8;
	assign AN = 8'b1111_1110;
	//VGA
	VGAController breakout(
	.clk(clock),
	.reset(reset), 		// Reset Signal
	.up(up),
	.left(left),
	.down(down),
	.right(right),
	.score(score),
	.ball_x(reg1),// Ball x-coordinate
	.ball_y(reg2),// Ball y-coordinate
	.hSync(hSync), 		// H Sync Signal
	.vSync(vSync), 		// Veritcal Sync Signal
	.VGA_R(VGA_R),  // Red Signal Bits
	.VGA_G(VGA_G),  // Green Signal Bits
	.VGA_B(VGA_B),  // Blue Signal Bits
	.isActive(isActive),
	.isContact(isContact),
	.px(px),	// Paddle x-coordinate
	.py(py)	// Paddle y-coordinate
	
);
	
	// Main Processing Unit
	processor CPU(.clock(clock), .reset(reset), 
								
		// ROM
		.address_imem(instAddr), .q_imem(instData),
									
		// Regfile
		.ctrl_writeEnable(rwe),     .ctrl_writeReg(rd),
		.ctrl_readRegA(rs1),     .ctrl_readRegB(rs2), 
		.data_writeReg(rData), .data_readRegA(regA), .data_readRegB(regB),
									
		// RAM
		.wren(mwe), .address_dmem(memAddr), 
		.data(memDataIn), .q_dmem(memDataOut)); 
	
	// Instruction Memory (ROM)
	ROM #(.MEMFILE({INSTR_FILE}))
	InstMem(.clk(clock), 
		.addr(instAddr[11:0]), 
		.dataOut(instData));
	
	// Register File
	regfile RegisterFile(.clock(clock), 
		.ctrl_writeEnable(rwe), .ctrl_reset(reset), 
		.ctrl_writeReg(rd),
		.ctrl_readRegA(rs1), .ctrl_readRegB(rs2),
		.VGAready(isActive), .paddlex(px), .paddley(py), .brickimp(isContact), .topbrickimp(topbrickimp), .bottombrickimp(bottombrickimp), .leftbrickimp(leftbrickimp),
		.data_writeReg(rData), .data_readRegA(regA), .data_readRegB(regB),
		.reg1(reg1), .reg2(reg2), .reg20(reg20), .reg22(reg22));
						
	// Processor Memory (RAM)
	RAM ProcMem(.clk(clock), 
		.wEn(mwe), 
		.addr(memAddr[11:0]), 
		.dataIn(memDataIn), 
		.dataOut(memDataOut));


	always @(isActive[0]) begin
		if(score>10)begin
		  	AN<= 8'b1111_1110;

			case(score % 10)

			0: SEG = 7'b0000001;
			1: SEG = 7'b1001111;
			2: SEG = 7'b0010010;
			3: SEG = 7'b0000110;
			4: SEG = 7'b1001100;
			5: SEG = 7'b0100100;
			6: SEG = 7'b0100000;
			7: SEG = 7'b0001111;
			8: SEG = 7'b0000000;
			9: SEG = 7'b0000100;
			default: SEG = 7'b0000001;

			endcase

			#100

			AN<= 8'b1111_1101;

			case(score / 10)

			0: SEG = 7'b0000001;
			1: SEG = 7'b1001111;
			2: SEG = 7'b0010010;
			3: SEG = 7'b0000110;
			4: SEG = 7'b1001100;
			5: SEG = 7'b0100100;
			6: SEG = 7'b0100000;
			7: SEG = 7'b0001111;
			8: SEG = 7'b0000000;
			9: SEG = 7'b0000100;
			default: SEG = 7'b0000001;

			endcase


		end




	end

endmodule
