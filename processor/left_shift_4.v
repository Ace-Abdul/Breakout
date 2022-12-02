module left_shift_4(shift_4_out, inputA);

input [31:0] inputA;

output [31:0] shift_4_out;

assign shift_4_out [31:4] = inputA[27:0];

assign shift_4_out [3:0] = 1'b0;

endmodule