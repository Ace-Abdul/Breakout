module bitwise_and(and_out, inputA, inputB);

input [31:0] inputA, inputB;

output [31:0] and_out;

and bit0 (and_out[0], inputA[0], inputB[0]);

and bit1 (and_out[1], inputA[1], inputB[1]);

and bit2 (and_out[2], inputA[2], inputB[2]);

and bit3 (and_out[3], inputA[3], inputB[3]);

and bit4 (and_out[4], inputA[4], inputB[4]);

and bit5 (and_out[5], inputA[5], inputB[5]);

and bit6 (and_out[6], inputA[6], inputB[6]);

and bit7 (and_out[7], inputA[7], inputB[7]);

and bit8 (and_out[8], inputA[8], inputB[8]);

and bit9 (and_out[9], inputA[9], inputB[9]);

and bit10 (and_out[10], inputA[10], inputB[10]);

and bit11 (and_out[11], inputA[11], inputB[11]);

and bit12 (and_out[12], inputA[12], inputB[12]);

and bit13 (and_out[13], inputA[13], inputB[13]);

and bit14 (and_out[14], inputA[14], inputB[14]);

and bit15 (and_out[15], inputA[15], inputB[15]);

and bit16 (and_out[16], inputA[16], inputB[16]);

and bit17 (and_out[17], inputA[17], inputB[17]);

and bit18 (and_out[18], inputA[18], inputB[18]);

and bit19 (and_out[19], inputA[19], inputB[19]);

and bit20 (and_out[20], inputA[20], inputB[20]);

and bit21 (and_out[21], inputA[21], inputB[21]);

and bit22 (and_out[22], inputA[22], inputB[22]);

and bit23 (and_out[23], inputA[23], inputB[23]);

and bit24 (and_out[24], inputA[24], inputB[24]);

and bit25 (and_out[25], inputA[25], inputB[25]);

and bit26 (and_out[26], inputA[26], inputB[26]);

and bit27 (and_out[27], inputA[27], inputB[27]);

and bit28 (and_out[28], inputA[28], inputB[28]);

and bit29 (and_out[29], inputA[29], inputB[29]);

and bit30 (and_out[30], inputA[30], inputB[30]);

and bit31 (and_out[31], inputA[31], inputB[31]);

endmodule