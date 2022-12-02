module left_shift_1 (shift_1_out, inputA);

input [31:0] inputA;

output [31:0] shift_1_out;

assign shift_1_out [31:1] = inputA[30:0];

assign shift_1_out [0] = 1'b0;

endmodule