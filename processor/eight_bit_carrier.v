module eight_bit_carrier(c1, c2, c3, c4, c5, c6, c7, inA, inB, c0);

input [7:0] inA, inB;
input c0;
wire g0, g1, g2, g3, g4, g5, g6, p0, p1, p2, p3, p4, p5, p6, c1_int1, c2_int1, c2_int2, c3_int1, c3_int2, c3_int3, c4_int1, c4_int2, c4_int3, c4_int4, c5_int1, c5_int2, c5_int3, c5_int4, c5_int5, c6_int1, c6_int2, c6_int3, c6_int4, c6_int5, c6_int6, c7_int1, c7_int2, c7_int3, c7_int4, c7_int5, c7_int6, c7_int7;
output c1, c2, c3, c4, c5, c6, c7;

and g0_make (g0, inA[0], inB[0]);
and g1_make (g1, inA[1], inB[1]);
and g2_make (g2, inA[2], inB[2]);
and g3_make (g3, inA[3], inB[3]);
and g4_make (g4, inA[4], inB[4]);
and g5_make (g5, inA[5], inB[5]);
and g6_make (g6, inA[6], inB[6]);

or p0_make (p0, inA[0], inB[0]);
or p1_make (p1, inA[1], inB[1]);
or p2_make (p2, inA[2], inB[2]);
or p3_make (p3, inA[3], inB[3]);
or p4_make (p4, inA[4], inB[4]);
or p5_make (p5, inA[5], inB[5]);
or p6_make (p6, inA[6], inB[6]);

and c1_int1_make (c1_int1, p0, c0);
or c1_make (c1, c1_int1, g0);

and c2_int1_make (c2_int1, c0, p0, p1);
and c2_int2_make (c2_int2, g0, p1);
or c2_make (c2, c2_int1, c2_int2, g1);

and c3_int1_make (c3_int1, c0, p0, p1, p2);
and c3_int2_make (c3_int2, g0, p1, p2);
and c3_int3_make (c3_int3, g1, p2);
or c3_make (c3, c3_int1, c3_int2, c3_int3, g2);

and c4_int1_make (c4_int1, c0, p0, p1, p2, p3);
and c4_int2_make (c4_int2, g0, p1, p2, p3);
and c4_int3_make (c4_int3, g1, p2, p3);
and c4_int4_make (c4_int4, g2, p3);
or c4_make (c4, c4_int1, c4_int2, c4_int3, c4_int4, g3);

and c5_int1_make (c5_int1, c0, p0, p1, p2, p3, p4);
and c5_int2_make (c5_int2, g0, p1, p2, p3, p4);
and c5_int3_make (c5_int3, g1, p2, p3, p4);
and c5_int4_make (c5_int4, g2, p3, p4);
and c5_int5_make (c5_int5, g3, p4);
or c5_make (c5, c5_int1, c5_int2, c5_int3, c5_int4, c5_int5, g4);

and c6_int1_make (c6_int1, c0, p0, p1, p2, p3, p4, p5);
and c6_int2_make (c6_int2, g0, p1, p2, p3, p4, p5);
and c6_int3_make (c6_int3, g1, p2, p3, p4, p5);
and c6_int4_make (c6_int4, g2, p3, p4, p5);
and c6_int5_make (c6_int5, g3, p4, p5);
and c6_int6_make (c6_int6, g4, p5);
or c6_make (c6, c6_int1, c6_int2, c6_int3, c6_int4, c6_int5, c6_int6, g5);

and c7_int1_make (c7_int1, c0, p0, p1, p2, p3, p4, p5, p6);
and c7_int2_make (c7_int2, g0, p1, p2, p3, p4, p5, p6);
and c7_int3_make (c7_int3, g1, p2, p3, p4, p5, p6);
and c7_int4_make (c7_int4, g2, p3, p4, p5, p6);
and c7_int5_make (c7_int5, g3, p4, p5, p6);
and c7_int6_make (c7_int6, g4, p5, p6);
and c7_int7_make (c7_int7, g5, p6);
or c7_make (c7, c7_int1, c7_int2, c7_int3, c7_int4, c7_int5, c7_int6, c7_int7, g6);

endmodule