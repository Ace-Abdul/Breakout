module right_shift_8(shift_8_out, inputA);

input [31:0] inputA;

output [31:0] shift_8_out;

assign shift_8_out [23:0] = inputA [31:8];

assign shift_8_out [24] = inputA [31];

assign shift_8_out [25] = inputA [31];

assign shift_8_out [26] = inputA [31];

assign shift_8_out [27] = inputA [31];

assign shift_8_out [28] = inputA [31];

assign shift_8_out [29] = inputA [31];

assign shift_8_out [30] = inputA [31];

assign shift_8_out [31] = inputA [31];

endmodule