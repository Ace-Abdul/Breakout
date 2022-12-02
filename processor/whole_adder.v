module whole_adder (result, carry_out, inA, inB, carry_in);

input [31:0] inA, inB;
input carry_in;

wire c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11, c12, c13, c14, c15, c16, c17, c18, c19, c20, c21, c22, c23, c24, c25, c26, c27, c28, c29, c30, c31;

output [31:0] result;
output carry_out;

thirtytwo_bit_carrier big_carry (c8, c16, c24, carry_out, inA, inB, carry_in);
eight_bit_carrier small_carry_1 (c1, c2, c3, c4, c5, c6, c7, inA[7:0], inB[7:0], carry_in);
eight_bit_carrier small_carry_2 (c9, c10, c11, c12, c13, c14, c15, inA[15:8], inB[15:8], c8);
eight_bit_carrier small_carry_3 (c17, c18, c19, c20, c21, c22, c23, inA[23:16], inB[23:16], c16);
eight_bit_carrier small_carry_4 (c25, c26, c27, c28, c29, c30, c31, inA[31:24], inB[31:24], c24);

bit_adder add_0 (result[0], inA[0], inB[0], carry_in);
bit_adder add_1 (result[1], inA[1], inB[1], c1);
bit_adder add_2 (result[2], inA[2], inB[2], c2);
bit_adder add_3 (result[3], inA[3], inB[3], c3);
bit_adder add_4 (result[4], inA[4], inB[4], c4);
bit_adder add_5 (result[5], inA[5], inB[5], c5);
bit_adder add_6 (result[6], inA[6], inB[6], c6);
bit_adder add_7 (result[7], inA[7], inB[7], c7);
bit_adder add_8 (result[8], inA[8], inB[8], c8);
bit_adder add_9 (result[9], inA[9], inB[9], c9);
bit_adder add_10 (result[10], inA[10], inB[10], c10);
bit_adder add_11 (result[11], inA[11], inB[11], c11);
bit_adder add_12 (result[12], inA[12], inB[12], c12);
bit_adder add_13 (result[13], inA[13], inB[13], c13);
bit_adder add_14 (result[14], inA[14], inB[14], c14);
bit_adder add_15 (result[15], inA[15], inB[15], c15);
bit_adder add_16 (result[16], inA[16], inB[16], c16);
bit_adder add_17 (result[17], inA[17], inB[17], c17);
bit_adder add_18 (result[18], inA[18], inB[18], c18);
bit_adder add_19 (result[19], inA[19], inB[19], c19);
bit_adder add_20 (result[20], inA[20], inB[20], c20);
bit_adder add_21 (result[21], inA[21], inB[21], c21);
bit_adder add_22 (result[22], inA[22], inB[22], c22);
bit_adder add_23 (result[23], inA[23], inB[23], c23);
bit_adder add_24 (result[24], inA[24], inB[24], c24);
bit_adder add_25 (result[25], inA[25], inB[25], c25);
bit_adder add_26 (result[26], inA[26], inB[26], c26);
bit_adder add_27 (result[27], inA[27], inB[27], c27);
bit_adder add_28 (result[28], inA[28], inB[28], c28);
bit_adder add_29 (result[29], inA[29], inB[29], c29);
bit_adder add_30 (result[30], inA[30], inB[30], c30);
bit_adder add_31 (result[31], inA[31], inB[31], c31);

endmodule