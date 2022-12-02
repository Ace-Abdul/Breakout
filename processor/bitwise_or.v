module bitwise_or(or_out, inputA, inputB);

input [31:0] inputA, inputB;

output [31:0] or_out;

or bit0 (or_out[0], inputA[0], inputB[0]);

or bit1 (or_out[1], inputA[1], inputB[1]);

or bit2 (or_out[2], inputA[2], inputB[2]);

or bit3 (or_out[3], inputA[3], inputB[3]);

or bit4 (or_out[4], inputA[4], inputB[4]);

or bit5 (or_out[5], inputA[5], inputB[5]);

or bit6 (or_out[6], inputA[6], inputB[6]);

or bit7 (or_out[7], inputA[7], inputB[7]);

or bit8 (or_out[8], inputA[8], inputB[8]);

or bit9 (or_out[9], inputA[9], inputB[9]);

or bit10 (or_out[10], inputA[10], inputB[10]);

or bit11 (or_out[11], inputA[11], inputB[11]);

or bit12 (or_out[12], inputA[12], inputB[12]);

or bit13 (or_out[13], inputA[13], inputB[13]);

or bit14 (or_out[14], inputA[14], inputB[14]);

or bit15 (or_out[15], inputA[15], inputB[15]);

or bit16 (or_out[16], inputA[16], inputB[16]);

or bit17 (or_out[17], inputA[17], inputB[17]);

or bit18 (or_out[18], inputA[18], inputB[18]);

or bit19 (or_out[19], inputA[19], inputB[19]);

or bit20 (or_out[20], inputA[20], inputB[20]);

or bit21 (or_out[21], inputA[21], inputB[21]);

or bit22 (or_out[22], inputA[22], inputB[22]);

or bit23 (or_out[23], inputA[23], inputB[23]);

or bit24 (or_out[24], inputA[24], inputB[24]);

or bit25 (or_out[25], inputA[25], inputB[25]);

or bit26 (or_out[26], inputA[26], inputB[26]);

or bit27 (or_out[27], inputA[27], inputB[27]);

or bit28 (or_out[28], inputA[28], inputB[28]);

or bit29 (or_out[29], inputA[29], inputB[29]);

or bit30 (or_out[30], inputA[30], inputB[30]);

or bit31 (or_out[31], inputA[31], inputB[31]);

endmodule