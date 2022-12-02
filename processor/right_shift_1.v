module right_shift_1(shift_1_out, inputA);

input [31:0] inputA;

output [31:0] shift_1_out;

assign shift_1_out [30:0] = inputA [31:1];

assign shift_1_out [31] = inputA [31];

endmodule