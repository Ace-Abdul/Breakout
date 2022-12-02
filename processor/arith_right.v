module arith_right(sra_out, inputA, shamt);

input [31:0] inputA;

input [4:0] shamt;

wire [31:0] shifted1, shifted2, shifted4, shifted8, shifted16, ans1, ans2, ans4, ans8;

output [31:0] sra_out;

right_shift_1 s1 (shifted1, inputA);

mux_2 m1 (ans1, shamt[0], inputA, shifted1);

right_shift_2 s2 (shifted2, ans1);

mux_2 m2 (ans2, shamt[1], ans1, shifted2);

right_shift_4 s4 (shifted4, ans2);

mux_2 m4 (ans4, shamt[2], ans2, shifted4);

right_shift_8 s8 (shifted8, ans4);

mux_2 m8 (ans8, shamt[3], ans4, shifted8);

right_shift_16 s16 (shifted16, ans8);

mux_2 m16 (sra_out, shamt[4], ans8, shifted16);

endmodule