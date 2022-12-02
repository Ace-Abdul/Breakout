module is_overflow(out_over, inA, inB, added_value);

input [31:0] inA, inB, added_value;

wire w1, w2;

output out_over;

xnor tester (w1, inA[31], inB[31]);

xor tester2 (w2, inA[31], added_value[31]);

and fin_ish (out_over, w1, w2);

endmodule