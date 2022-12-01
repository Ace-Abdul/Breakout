
module breakout(     
	input clk, 			// 100 MHz System Clock
	input reset, 		// Reset Signal
//	input rst,
	input up,
	input left,
	input down,
	input right
	
);

	wire hSync; 		// H Sync Signal
	wire vSync; 		// Veritcal Sync Signal
	wire [3:0] VGA_R;  // Red Signal Bits
	wire [3:0] VGA_G;  // Green Signal Bits
	wire [3:0] VGA_B;  // Blue Signal Bits
	wire isActive;
	wire isContact;
	wire [9:0] px;	// Paddle x-coordinate
	wire [8:0] py;	// Paddle y-coordinate
	wire ps2_clk;
	wire ps2_data;
	wire ball_x;
	assign ball_x = 1'b0;

    VGAController bo(     
	clk, 			// 100 MHz System Clock
	reset, 		// Reset Signal
	up,
	left,
	down,
	right,
	ball_x,// Ball x-coordinate
	ball_x,// Ball x-coordinate
	hSync, 		// H Sync Signal
	vSync, 		// Veritcal Sync Signal
	VGA_R,  // Red Signal Bits
	VGA_G,  // Green Signal Bits
	VGA_B,  // Blue Signal Bits
	isActive,
	isContact,
	px,	// Paddle x-coordinate
	py,	// Paddle y-coordinate
	ps2_clk,
	ps2_data);
	

	
endmodule