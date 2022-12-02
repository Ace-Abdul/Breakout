module are_equal (out_eq, inA);

input [31:0] inA;
wire w1, w2, w3, w4;

output out_eq;

or test1 (w1, inA[0], inA[1], inA[2], inA[3], inA[4], inA[5], inA[6], inA[7]);

or test2 (w2, inA[8], inA[9], inA[10], inA[11], inA[12], inA[13], inA[14], inA[15]);

or test3 (w3, inA[16], inA[17], inA[18], inA[19], inA[20], inA[21], inA[22], inA[23]);

or test4 (w4, inA[24], inA[25], inA[26], inA[27], inA[28], inA[29], inA[30], inA[31]);

or testfinal (out_eq, w1, w2, w3, w4);

endmodule