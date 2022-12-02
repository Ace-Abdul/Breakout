module large_right_shift_2(shift_2_out, inputA);

input [64:0] inputA;

output [64:0] shift_2_out;

assign shift_2_out [62:0] = inputA [64:2];

assign shift_2_out [63] = inputA [64];

assign shift_2_out [64] = inputA [64];

endmodule