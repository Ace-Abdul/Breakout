module right_shift_16(shift_16_out, inputA);

input [31:0] inputA;

output [31:0] shift_16_out;

assign shift_16_out [15:0] = inputA [31:16];

assign shift_16_out [16] = inputA [31];

assign shift_16_out [17] = inputA [31];

assign shift_16_out [18] = inputA [31];

assign shift_16_out [19] = inputA [31];

assign shift_16_out [20] = inputA [31];

assign shift_16_out [21] = inputA [31];

assign shift_16_out [22] = inputA [31];

assign shift_16_out [23] = inputA [31];

assign shift_16_out [24] = inputA [31];

assign shift_16_out [25] = inputA [31];

assign shift_16_out [26] = inputA [31];

assign shift_16_out [27] = inputA [31];

assign shift_16_out [28] = inputA [31];

assign shift_16_out [29] = inputA [31];

assign shift_16_out [30] = inputA [31];

assign shift_16_out [31] = inputA [31];

endmodule