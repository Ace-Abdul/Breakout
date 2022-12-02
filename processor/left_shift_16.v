module left_shift_16(shift_16_out, inputA);

input [31:0] inputA;

output [31:0] shift_16_out;

assign shift_16_out [31:16] = inputA[15:0];

assign shift_16_out [15:0] = 1'b0;

endmodule