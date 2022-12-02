module left_shift_1_large_div (shift_1_out, inputA, new_bit);

input [63:0] inputA;
input new_bit;

output [63:0] shift_1_out;

assign shift_1_out [63:1] = inputA[62:0];

assign shift_1_out [0] = new_bit;

endmodule