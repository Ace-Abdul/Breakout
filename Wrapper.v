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

module Wrapper (clock, reset, up, left, down, right, VGA_R, VGA_G, VGA_B, hSync, vSync, AN, SEG, LED, JB);
	input clock, reset, up, left, down, right;
	input [10:0] JB;
	output [3:0] VGA_R, VGA_G, VGA_B;
	output [7:0]  AN;
	output [6:0] SEG;
	output [15:0] LED;
	output hSync, vSync;
	
//VGA wires
	wire [31:0] isActive;
	wire [31:0] px;	// Paddle x-coordinate
	wire [31:0] py;	// Paddle y-coordinate

//Processor wires
	wire mwe, rwe;
	wire[4:0] rd, rs1, rs2;
	wire[31:0] instAddr, instData, 
		rData, regA, regB, reg1, reg2, reg5, reg20, reg22, VGAReady, paddlex, paddley, brickimp, topbrickimp, bottombrickimp, leftbrickimp, rightbrickimp,
		memAddr, memDataIn, memDataOut;


	// ADD YOUR MEMORY FILE HERE
	localparam INSTR_FILE = "C:/Users/mrc76/Desktop/Ece350/Processor/Test Files/Assembly Files/final.mem";
	wire [31:0] score;
	//assign score = brickimp[0] ? 32'd15 : 32'd21;
	
	//VGA
	VGAController bo(
	.clk(clock),
	.reset(reset), 		// Reset Signal
	.up(up),
	.left(!JB[3]),
	.down(down),
	.right(!JB[2]),
	.ball_x(reg1),// Ball x-coordinate
	.ball_y(reg2),// Ball y-coordinate
	.reg5(reg5),
	.lives(reg22),
	.hSync(hSync), 		// H Sync Signal
	.vSync(vSync), 		// Veritcal Sync Signal
	.VGA_R(VGA_R),  // Red Signal Bits
	.VGA_G(VGA_G),  // Green Signal Bits
	.VGA_B(VGA_B),  // Blue Signal Bits
	.isActive(isActive),
	.score(score),
	.isContact(brickimp),
	.isTContact(topbrickimp),
	.isBContact(bottombrickimp),
	.isLContact(leftbrickimp),
	.isRContact(rightbrickimp),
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
		.VGAready(isActive), .paddlex(px), .paddley(py), .brickimp(brickimp), .topbrickimp(topbrickimp), .bottombrickimp(bottombrickimp), .leftbrickimp(leftbrickimp), .rightbrickimp(rightbrickimp),
		.data_writeReg(rData), .data_readRegA(regA), .data_readRegB(regB),
		.reg1(reg1), .reg2(reg2), .reg5(reg5), .reg20(reg20), .reg22(reg22));
						
	// Processor Memory (RAM)
	RAM ProcMem(.clk(clock), 
		.wEn(mwe), 
		.addr(memAddr[11:0]), 
		.dataIn(memDataIn), 
		.dataOut(memDataOut));
		
	seg7_control SEGDISP(clock,score, SEG, 1'b0, AN);
//	assign LED[0] = brickimp[0];
//	assign LED[1] = topbrickimp[0];
//	assign LED[2] = bottombrickimp[0];
//	assign LED[3] = leftbrickimp[0];
//	assign LED[4] = rightbrickimp[0];
	

endmodule
