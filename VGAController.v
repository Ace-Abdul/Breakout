`timescale 1 ns/ 100 ps
module VGAController(
	input clk, 			// 100 MHz System Clock
	input reset, 		// Reset Signal
	input up,
	input left,
	input down,
	input right,
	input [31:0] ball_x,// Ball x-coordinate
	input [31:0] ball_y,// Ball y-coordinate
	input [31:0] reg5,
	input [31:0] lives,
	output hSync, 		// H Sync Signal
	output vSync, 		// Veritcal Sync Signal
	output[3:0] VGA_R,  // Red Signal Bits
	output[3:0] VGA_G,  // Green Signal Bits
	output[3:0] VGA_B,  // Blue Signal Bits
	output [31:0] isActive,
	output reg [31:0] isContact, isTContact, isBContact, isLContact, isRContact,
	output [31:0] px, score,	// Paddle x-coordinate
	output [31:0] py	// Paddle y-coordinate
);
	
	// Lab Memory Files Location
	localparam FILES_PATH = "C:/Users/mrc76/Desktop/Ece350/Processor/mem/";
//	localparam FILES_PATH = "C:\Users\aka40\Documents\Breakout-main\mem";

	// Clock divider 100 MHz -> 25 MHz
	wire clk25; // 25MHz clock

	reg[1:0] pixCounter = 0;      // Pixel counter to divide the clock
    assign clk25 = pixCounter[1]; // Set the clock high whenever the second bit (2) is high
	always @(posedge clk) begin
		pixCounter <= pixCounter + 1; // Since the reg is only 3 bits, it will reset every 8 cycles
	end

	// VGA Timing Generation for a Standard VGA Screen
	localparam 
		VIDEO_WIDTH = 640,  // Standard VGA Width
		VIDEO_HEIGHT = 480; // Standard VGA Height

	wire active, screenEnd;
	wire[9:0] x;
	wire[8:0] y;
	
	VGATimingGenerator #(
		.HEIGHT(VIDEO_HEIGHT), // Use the standard VGA Values
		.WIDTH(VIDEO_WIDTH))
	Display( 
		.clk25(clk25),  	   // 25MHz Pixel Clock
		.reset(reset),		   // Reset Signal
		.screenEnd(screenEnd), // High for one cycle when between two frames
		.active(active),	   // High when drawing pixels
		.hSync(hSync),  	   // Set Generated H Signal
		.vSync(vSync),		   // Set Generated V Signal
		.x(x), 				   // X Coordinate (from left)
		.y(y)); 			   // Y Coordinate (from top)	   

	// Image Data to Map Pixel Location to Color Address
	localparam 
		PIXEL_COUNT = VIDEO_WIDTH*VIDEO_HEIGHT, 	             // Number of pixels on the screen
		PIXEL_ADDRESS_WIDTH = $clog2(PIXEL_COUNT) + 1,           // Use built in log2 command
		BITS_PER_COLOR = 12, 	  								 // Nexys A7 uses 12 bits/color
		PALETTE_COLOR_COUNT = 256, 								 // Number of Colors available
		PALETTE_ADDRESS_WIDTH = $clog2(PALETTE_COLOR_COUNT) + 1, // Use built in log2 Command

		BITS_PER_BLOCK = 4,
		BLOCK_COUNT = 80,
		BLOCK_ADDRESS_WIDTH = $clog2(BLOCK_COUNT) + 1;

	wire[PIXEL_ADDRESS_WIDTH-1:0] imgAddress;  	 // Image address for the image data
	wire[PALETTE_ADDRESS_WIDTH-1:0] colorAddr; 	 // Color address for the color palette
	assign imgAddress = x + 640*y;				 // Address calculated coordinate

	RAM_VGA #(		
		.DEPTH(PIXEL_COUNT), 				     // Set RAM depth to contain every pixel
		.DATA_WIDTH(PALETTE_ADDRESS_WIDTH),      // Set data width according to the color palette
		.ADDRESS_WIDTH(PIXEL_ADDRESS_WIDTH),     // Set address with according to the pixel count
		.MEMFILE({FILES_PATH, "image.mem"}))     // Memory initialization

	ImageData(
		.clk(clk), 						 		// Falling edge of the 100 MHz clk
		.addr(imgAddress),					 	// Image data address
		.dataOut(colorAddr),				 	// Color palette address
		.wEn(1'b0)); 						 	// We're always reading

	RAM_VGA #(
		.DEPTH(PALETTE_COLOR_COUNT), 		       // Set depth to contain every color		
		.DATA_WIDTH(BITS_PER_COLOR), 		       // Set data width according to the bits per color
		.ADDRESS_WIDTH(PALETTE_ADDRESS_WIDTH),     // Set address width according to the color count
		.MEMFILE({FILES_PATH, "colors.mem"}))  // Memory initialization
	ColorPalette(
		.clk(clk), 							   	   // Rising edge of the 100 MHz clk
		.addr(colorAddr),					       // Address from the ImageData RAM
		.dataOut(colorData),				       // Color at current pixel
		.wEn(1'b0)); 						       // We're always reading

	// RAM_VGA #(
	// 	.DEPTH(BLOCK_COUNT), 		       // Set depth to contain every color		
	// 	.DATA_WIDTH(BITS_PER_BLOCK), 		       // Set data width according to the bits per color
	// 	.ADDRESS_WIDTH(BLOCK_ADDRESS_WIDTH),     // Set address width according to the color count
	// 	.MEMFILE({FILES_PATH, "hits.mem"}))  // Memory initialization
	// BlocksHits(
	// 	.clk(clk), 							   	   // Rising edge of the 100 MHz clk
	// 	.addr(blockAddr),					       // Address of current block
	// 	.dataOut(blockHits),				       // Remaining hits at current block
	// 	.wEn(1'b0)); 						       

	// Color Palette to Map Color Address to 12-Bit Color
	wire[BITS_PER_COLOR - 1: 0] colorData; // 12-bit color data at current pixel

	wire[BLOCK_ADDRESS_WIDTH-1:0] blockAddr; 	 // Block address 
	//wire[BITS_PER_BLOCK - 1: 0] blockHits; 
	wire wEnHits;
	reg [31:0] wasTContact, wasLContact, wasBContact;

	assign blockAddr = (y/40)*16 + (x/40);

	// Assign to output color from register if active
	wire[BITS_PER_COLOR-1:0] colorOut, blockColor, paddleColor, RED, GREEN, BLUE, WHITE, YELLOW, notBackgroundColor; 			  
	wire isBlock, isEdge, isPaddle, isBall, contact;
	wire isWin, isLose;
	
//    reg [31:0] isRContact;
	// reg [8:0] ball_y[8:0] ;
	reg [9:0] paddle_x;
	reg [8:0] paddle_y;
	reg [63:0] blockHits;
	assign isActive = screenEnd ? 32'b1 : 32'b0;

	assign px = {22'b0,paddle_x};
	assign py = {23'b0,paddle_y};
	initial begin
	   paddle_x = 10'd300;
	   paddle_y = 9'd440;
//     blockHits = 80'b1111_1111_1111_1111_1111_1111_1111_1111_1111_1111_1111_1111_1111_1111_1111_1111_1111_1111_1111_1111;
	   blockHits = 64'b1111_1111_1111_1111_1111_1111_1111_1111_1111_1111_1111_1111_0000_0000_0000_0000;
//     blockHits = 64'b0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000_0000;
	   #20;
	   $finish;
	end
    integer i;
    always @(posedge screenEnd) begin
//       if(up | left | down | right)begin
//        assign contact = 1'b0;
//       end
       
	   if (paddle_x > 3 & left) begin
	       paddle_x <= paddle_x - 10'd3;
	   end
	   
	   if (paddle_x < 600 & right) begin
	       paddle_x <= paddle_x + 10'd3;
	   end

	//    if (paddle_y > 7 & up) begin
	//        paddle_y <= paddle_y - 9'd3;
	//    end
	   
	//    if (paddle_y < 472 & down) begin
	//        paddle_y <= paddle_y + 9'd3;
//	   if (reset) begin
//		 blockHits = 64'b1111_1111_1111_1111_1111_1111_1111_1111_1111_1111_1111_1111_1111_1111_1111_1111;
//	   end
	   //end
        end
        always @(posedge screenEnd) begin
	   if(isTContact) begin
	       if (reg5 == 1) begin
	           blockHits[((ball_y[8:0] - 2)/40)*16+((ball_x[9:0] + 4)/40)] <= 1'b0;
	       end
	       if (reg5 == 2) begin
	           blockHits[((ball_y[8:0] - 2)/40)*16+((ball_x[9:0])/40)] <= 1'b0;
	       end
	       if (reg5 == 3) begin
	           blockHits[((ball_y[8:0] + 2)/40)*16+((ball_x[9:0] + 4)/40)] <= 1'b0;
	       end
	       if (reg5 == 4) begin
	           blockHits[((ball_y[8:0] + 2)/40)*16+((ball_x[9:0])/40)] <= 1'b0;
	       end
	   end
	   else if (isBContact && ball_y[8:0] < 130) begin
	       if (reg5 == 1) begin
	           blockHits[((ball_y[8:0] + 2)/40)*16+((ball_x[9:0] + 4)/40)] <= 1'b0;
	       end
	       if (reg5 == 2) begin
	           blockHits[((ball_y[8:0] + 2)/40)*16+((ball_x[9:0])/40)] <= 1'b0;
	       end
	       if (reg5 == 3) begin
	           blockHits[((ball_y[8:0] + 6)/40)*16+((ball_x[9:0] + 4)/40)] <= 1'b0;
	       end
	       if (reg5 == 4) begin
	           blockHits[((ball_y[8:0] + 6)/40)*16+((ball_x[9:0])/40)] <= 1'b0;
	       end
	   end
	   else if (isLContact) begin
	       if (reg5 == 1) begin
	           blockHits[((ball_y[8:0])/40)*16+((ball_x[9:0] + 2)/40)] <= 1'b0;
	       end
	       if (reg5 == 2) begin
	           blockHits[((ball_y[8:0])/40)*16+((ball_x[9:0] - 2)/40)] <= 1'b0;
	       end
	       if (reg5 == 3) begin
	           blockHits[((ball_y[8:0] + 4)/40)*16+((ball_x[9:0] + 2)/40)] <= 1'b0;
	       end
	       if (reg5 == 4) begin
	           blockHits[((ball_y[8:0] + 4)/40)*16+((ball_x[9:0] - 2)/40)] <= 1'b0;
	       end
	   end
	    else if (isRContact) begin
	       if (reg5 == 1) begin
	           blockHits[((ball_y[8:0])/40)*16+((ball_x[9:0] + 6)/40)] <= 1'b0;
	       end
	       if (reg5 == 2) begin
	           blockHits[((ball_y[8:0])/40)*16+((ball_x[9:0] + 2)/40)] <= 1'b0;
	       end
	       if (reg5 == 3) begin
	           blockHits[((ball_y[8:0] + 4)/40)*16+((ball_x[9:0] + 6)/40)] <= 1'b0;
	       end
	       if (reg5 == 4) begin
	           blockHits[((ball_y[8:0] + 4)/40)*16+((ball_x[9:0] + 2)/40)] <= 1'b0;
	       end
	   end
	       
//	       for(yp=ball_y[8:0] ; yp<6; yp=yp+1) begin
//		      for(xp=ball_x[9:0] ; xp<6; xp=xp+1)begin
//				blockHits [(yp/40)*16 + (xp/40) ] <= 1'b0;
//			  end
//           isTContact <=  ball_y[8:0] <160 && (blockHits[((ball_y[8:0])/40)*16+((ball_x[9:0] + 1)/40)] || blockHits[((ball_y[8:0])/40)*16+((ball_x[9:0] + 2)/40)] ||  blockHits[((ball_y[8:0])/40)*16+((ball_x[9:0] + 3)/40)] ||  blockHits[((ball_y[8:0])/40)*16+((ball_x[9:0] + 4)/40)]) ? 32'b1 : 32'b0; 
//	       isLContact <=  ball_y[8:0] <160 && (blockHits[((ball_y[8:0] + 1)/40)*16+((ball_x[9:0])/40)] || blockHits[((ball_y[8:0] + 2)/40)*16+((ball_x[9:0])/40)] || blockHits[((ball_y[8:0] + 3)/40)*16+((ball_x[9:0])/40)] || blockHits[((ball_y[8:0] + 4)/40)*16+((ball_x[9:0])/40)]) ? 32'b1 : 32'b0;
//	       isBContact <=  ball_y[8:0] <130 && (blockHits[((ball_y[8:0] + 5)/40)*16+((ball_x[9:0] + 1)/40)] || blockHits[((ball_y[8:0] + 5)/40)*16+((ball_x[9:0] + 2)/40)] || blockHits[((ball_y[8:0] + 5)/40)*16+((ball_x[9:0] + 3)/40)] || blockHits[((ball_y[8:0] + 5)/40)*16+((ball_x[9:0] + 4)/40)]) ? 32'b1 : 32'b0;
//	       isRContact <=  ball_y[8:0] <160 && (blockHits[((ball_y[8:0] + 1)/40)*16+((ball_x[9:0] + 5)/40)] || blockHits[((ball_y[8:0] + 2)/40)*16+((ball_x[9:0] + 5)/40)] || blockHits[((ball_y[8:0] + 3)/40)*16+((ball_x[9:0] + 5)/40)] || blockHits[((ball_y[8:0] + 4)/40)*16+((ball_x[9:0] + 5)/40)]) ? 32'b1 : 32'b0;
//           isContact <= (isTContact || isLContact || isBContact || isRContact);
        wasTContact <= isTContact;
        wasLContact <= isLContact;
        wasBContact <= isBContact;
        isTContact <=  ball_y[8:0] <160 && blockHits[((ball_y[8:0])/40)*16+((ball_x[9:0] + 2)/40)] && (reg5 == 3 || reg5 == 4) && (ball_y[8:0] % 40 > 35)? 32'b1 : 32'b0; 
	    isLContact <=  ball_y[8:0] <160 && blockHits[((ball_y[8:0] + 2)/40)*16+((ball_x[9:0])/40)] && (reg5 == 1 || reg5 == 3) && (ball_x[9:0] % 40 > 35)? 32'b1 : 32'b0;
	    isBContact <=  ball_y[8:0] <130 && blockHits[((ball_y[8:0] + 4)/40)*16+((ball_x[9:0] + 2)/40)] && (reg5 == 1 || reg5 == 2) && ((ball_y[8:0] + 4) % 40 < 5) ? 32'b1 : 32'b0;
	    isRContact <=  ball_y[8:0] <160 && blockHits[((ball_y[8:0] + 2)/40)*16+((ball_x[9:0] + 4)/40)] && (reg5 == 2 || reg5 == 4) && ((ball_x[9:0] + 4) % 40 < 5)  && (!blockHits[((ball_y[8:0])/40)*16+((ball_x[9:0])/40) -1]) && (!isTContact) && (!isBContact) && (!isLContact) && (!wasTContact) && (!wasBContact) && (!wasLContact)? 32'b1 : 32'b0;
        isContact <= (isTContact || isLContact || isBContact || isRContact) ? 32'b1 : 32'b0;
//	   	if (isContact[0]) begin
//	       #10000 $finish;
//	    end
	end
//	assign isContact =  ball_y[8:0] <=160 && (blockHits[((ball_y[8:0])/40)*16+((ball_x[9:0] + 1)/40)] || blockHits[((ball_y[8:0])/40)*16+((ball_x[9:0] + 2)/40)] ||  blockHits[((ball_y[8:0])/40)*16+((ball_x[9:0] + 3)/40)] ||  blockHits[((ball_y[8:0])/40)*16+((ball_x[9:0] + 4)/40)]) ;
//	assign isTContact =  ball_y[8:0] <=160 && (blockHits[((ball_y[8:0] + 1)/40)*16+((ball_x[9:0])/40)] || blockHits[((ball_y[8:0] + 2)/40)*16+((ball_x[9:0])/40)] || blockHits[((ball_y[8:0] + 3)/40)*16+((ball_x[9:0])/40)] || blockHits[((ball_y[8:0] + 4)/40)*16+((ball_x[9:0])/40)]);
//	assign isBContact =  ball_y[8:0] <=160 && (blockHits[((ball_y[8:0] + 1)/40)*16+((ball_x[9:0] + 5)/40)] || blockHits[((ball_y[8:0] + 2)/40)*16+((ball_x[9:0] + 5)/40)] || blockHits[((ball_y[8:0] + 3)/40)*16+((ball_x[9:0] + 5)/40)] || blockHits[((ball_y[8:0] + 4)/40)*16+((ball_x[9:0] + 5)/40)]);
//	assign isLContact =  ball_y[8:0] <=160 && (blockHits[((ball_y[8:0] + 5)/40)*16+((ball_x[9:0] + 1)/40)] || blockHits[((ball_y[8:0] + 5)/40)*16+((ball_x[9:0] + 2)/40)] || blockHits[((ball_y[8:0] + 5)/40)*16+((ball_x[9:0] + 3)/40)] || blockHits[((ball_y[8:0] + 5)/40)*16+((ball_x[9:0] + 4)/40)]);

//	assign contact =  ball_y[8:0] <=160 && (blockHits [(ball_y[8:0] /40)*16 + (ball_x[9:0] /40)] || blockHits [((ball_y[8:0] +5)/40)*16+((ball_x[9:0] +5)/40)]  || blockHits [(ball_y[8:0] /40)*16 + (ball_x[9:0] +5)/40 ]  || blockHits [((ball_y[8:0] +5)/40)*16 + ((ball_x[9:0] +5)/40) ]);
assign score = 48 - blockHits[0] - blockHits[1] - blockHits[2]- blockHits[3]- blockHits[4]- blockHits[5]- blockHits[6]- blockHits[7]- blockHits[8]- blockHits[9]
- blockHits[10] - blockHits[11] - blockHits[12]- blockHits[13]- blockHits[14]- blockHits[15]- blockHits[16]- blockHits[17]- blockHits[18]- blockHits[19]
- blockHits[20] - blockHits[21] - blockHits[22]- blockHits[23]- blockHits[24]- blockHits[25]- blockHits[26]- blockHits[27]- blockHits[28]- blockHits[29] 
- blockHits[30] - blockHits[31] - blockHits[32]- blockHits[33]- blockHits[34]- blockHits[35]- blockHits[36]- blockHits[37]- blockHits[38]- blockHits[39] 
- blockHits[40] - blockHits[41] - blockHits[42]- blockHits[43]- blockHits[44]- blockHits[45]- blockHits[46]- blockHits[47]- blockHits[48]- blockHits[49] 
- blockHits[50] - blockHits[51] - blockHits[52]- blockHits[53]- blockHits[54]- blockHits[55]- blockHits[56]- blockHits[57]- blockHits[58]- blockHits[59]
- blockHits[60] - blockHits[61] - blockHits[62]- blockHits[63];
//    assign isContact = contact ? 32'b1 : 32'b0;
//    assign isTContact = tcontact ? 32'b1 : 32'b0;
//    assign isBContact = bcontact ? 32'b1 : 32'b0;
//    assign isLContact = lcontact ? 32'b1 : 32'b0;
    assign RED = 12'b1111_0000_0000; 
	assign GREEN = 12'b0000_1111_0000; 
	assign BLUE = 12'b0000_0000_1111; 
	assign YELLOW =12'b1111_1111_0000;	 
	assign WHITE =12'b1111_1111_1111;	 
	assign colorOut = active ? colorData : 12'd0; // When not active, output black
	
	assign isBlock = (y < 160) &&  (blockHits[blockAddr]);
	assign isBlockEdge = isBlock && (x > 0) && (y % 40 == 0 || x % 40 == 0);
	assign blockColor = (isBlockEdge || isLivesEdge) && !isLose ? 12'd0 : RED;
	wire isLives, isLivesEdge;
	assign isLivesEdge = ((x==628 && isLives)||(x==634 && isLives));
	assign paddleColor = isPaddle ? BLUE : blockColor;
	//assign livesColor = isBall || isLives ? YELLOW : paddleColor;
	//assign livesEdge = ((x==630 && isLives)||(x==635 && isLives)) ? YELLOW : paddleColor;

	assign notBackgroundColor = isBall || (isLives && !isLivesEdge) ? YELLOW : paddleColor;

    assign isBall = ((x >= ball_x) & (x <= ball_x + 5)) & ((y >= ball_y) & (y <= ball_y + 5));
	assign isLives = (((x >= 623) && lives==3) || ((x >= 629) && lives==2) || ((x >= 635) && lives==1)) && ((y >=475));
	assign isPaddle = ((x >= paddle_x) & (x <= paddle_x + 40)) & ((y >= paddle_y) & (y <= paddle_y + 10));
	// wrapper(ball_x[9:0] , ball_y[8:0] , contact, active)

    assign isWin = (score == 48);
    assign isLose = (lives < 1);

	// Quickly assign the output colors to their channels using concatenation
	
	wire[3:0] VGA_Rint, VGA_Gint, VGA_Bint, VGA_Rint2, VGA_Gint2, VGA_Bint2;
	assign {VGA_Rint, VGA_Gint, VGA_Bint} = (isBlock || isPaddle || isBall || isLives) ? notBackgroundColor : 12'd0;
	assign {VGA_Rint2, VGA_Gint2, VGA_Bint2} = isLose ? RED : {VGA_Rint, VGA_Gint, VGA_Bint};
	assign {VGA_R, VGA_G, VGA_B} = (isBlock || isPaddle || isBall || isLives)&& !isWin ? notBackgroundColor : GREEN;
endmodule
