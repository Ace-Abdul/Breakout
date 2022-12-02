module right_shift_2(shift_2_out, inputA);

input [31:0] inputA;

output [31:0] shift_2_out;

assign shift_2_out [29:0] = inputA [31:2];

assign shift_2_out [30] = inputA [31];

assign shift_2_out [31] = inputA [31];

endmodule