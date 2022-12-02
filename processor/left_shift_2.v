module left_shift_2(shift_2_out, inputA);

input [31:0] inputA;

output [31:0] shift_2_out;

assign shift_2_out [31:2] = inputA[29:0];

assign shift_2_out [1:0] = 1'b0;

endmodule