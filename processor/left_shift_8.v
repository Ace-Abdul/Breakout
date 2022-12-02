module left_shift_8(shift_8_out, inputA);

input [31:0] inputA;

output [31:0] shift_8_out;

assign shift_8_out [31:8] = inputA[23:0];

assign shift_8_out [7:0] = 1'b0;

endmodule