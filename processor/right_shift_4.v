module right_shift_4(shift_4_out, inputA);

input [31:0] inputA;

output [31:0] shift_4_out;

assign shift_4_out [27:0] = inputA [31:4];

assign shift_4_out [28] = inputA [31];

assign shift_4_out [29] = inputA [31];

assign shift_4_out [30] = inputA [31];

assign shift_4_out [31] = inputA [31];

endmodule