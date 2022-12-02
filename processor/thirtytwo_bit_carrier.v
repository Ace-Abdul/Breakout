module thirtytwo_bit_carrier(c8, c16, c24, c32, inA, inB, c0);

input [31:0] inA, inB;

input c0;

wire g0, g1, g2, g3, g4, g5, g6, g7, g8, g9, g10, g11, g12, g13, g14, g15, g16, g17, g18, g19, g20, g21, g22, g23, g24, g25, g26, g27, g28, g29, g30, g31, p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20, p21, p22, p23, p24, p25, p26, p27, p28, p29, p30, p31, P0, P1, P2, P3, G0_int1, G0_int2, G0_int3, G0_int4, G0_int5, G0_int6, G0_int7, G0, G1_int1, G1_int2, G1_int3, G1_int4, G1_int5, G1_int6, G1_int7, G1, G2_int1, G2_int2, G2_int3, G2_int4, G2_int5, G2_int6, G2_int7, G2, G3_int1, G3_int2, G3_int3, G3_int4, G3_int5, G3_int6, G3_int7, G3, c8_int1, c16_int1, c16_int2, c24_int1, c24_int2, c24_int3, c32_int1, c32_int2, c32_int3, c32_int4;

output c8, c16, c24, c32;

and g0_make (g0, inA[0], inB[0]);
and g1_make (g1, inA[1], inB[1]);
and g2_make (g2, inA[2], inB[2]);
and g3_make (g3, inA[3], inB[3]);
and g4_make (g4, inA[4], inB[4]);
and g5_make (g5, inA[5], inB[5]);
and g6_make (g6, inA[6], inB[6]);
and g7_make (g7, inA[7], inB[7]);
and g8_make (g8, inA[8], inB[8]);
and g9_make (g9, inA[9], inB[9]);
and g10_make (g10, inA[10], inB[10]);
and g11_make (g11, inA[11], inB[11]);
and g12_make (g12, inA[12], inB[12]);
and g13_make (g13, inA[13], inB[13]);
and g14_make (g14, inA[14], inB[14]);
and g15_make (g15, inA[15], inB[15]);
and g16_make (g16, inA[16], inB[16]);
and g17_make (g17, inA[17], inB[17]);
and g18_make (g18, inA[18], inB[18]);
and g19_make (g19, inA[19], inB[19]);
and g20_make (g20, inA[20], inB[20]);
and g21_make (g21, inA[21], inB[21]);
and g22_make (g22, inA[22], inB[22]);
and g23_make (g23, inA[23], inB[23]);
and g24_make (g24, inA[24], inB[24]);
and g25_make (g25, inA[25], inB[25]);
and g26_make (g26, inA[26], inB[26]);
and g27_make (g27, inA[27], inB[27]);
and g28_make (g28, inA[28], inB[28]);
and g29_make (g29, inA[29], inB[29]);
and g30_make (g30, inA[30], inB[30]);
and g31_make (g31, inA[31], inB[31]);

or p0_make (p0, inA[0], inB[0]);
or p1_make (p1, inA[1], inB[1]);
or p2_make (p2, inA[2], inB[2]);
or p3_make (p3, inA[3], inB[3]);
or p4_make (p4, inA[4], inB[4]);
or p5_make (p5, inA[5], inB[5]);
or p6_make (p6, inA[6], inB[6]);
or p7_make (p7, inA[7], inB[7]);
or p8_make (p8, inA[8], inB[8]);
or p9_make (p9, inA[9], inB[9]);
or p10_make (p10, inA[10], inB[10]);
or p11_make (p11, inA[11], inB[11]);
or p12_make (p12, inA[12], inB[12]);
or p13_make (p13, inA[13], inB[13]);
or p14_make (p14, inA[14], inB[14]);
or p15_make (p15, inA[15], inB[15]);
or p16_make (p16, inA[16], inB[16]);
or p17_make (p17, inA[17], inB[17]);
or p18_make (p18, inA[18], inB[18]);
or p19_make (p19, inA[19], inB[19]);
or p20_make (p20, inA[20], inB[20]);
or p21_make (p21, inA[21], inB[21]);
or p22_make (p22, inA[22], inB[22]);
or p23_make (p23, inA[23], inB[23]);
or p24_make (p24, inA[24], inB[24]);
or p25_make (p25, inA[25], inB[25]);
or p26_make (p26, inA[26], inB[26]);
or p27_make (p27, inA[27], inB[27]);
or p28_make (p28, inA[28], inB[28]);
or p29_make (p29, inA[29], inB[29]);
or p30_make (p30, inA[30], inB[30]);
or p31_make (p31, inA[31], inB[31]);

and P0_make (P0, p0, p1, p2, p3, p4, p5, p6, p7);
and P1_make (P1, p8, p9, p10, p11, p12, p13, p14, p15);
and P2_make (P2, p16, p17, p18, p19, p20, p21, p22, p23);
and P3_make (P3, p24, p25, p26, p27, p28, p29, p30, p31);

and G0_int1_make (G0_int1, p7, g6);
and G0_int2_make (G0_int2, p7, p6, g5);
and G0_int3_make (G0_int3, p7, p6, p5, g4);
and G0_int4_make (G0_int4, p7, p6, p5, p4, g3);
and G0_int5_make (G0_int5, p7, p6, p5, p4, p3, g2);
and G0_int6_make (G0_int6, p7, p6, p5, p4, p3, p2, g1);
and G0_int7_make (G0_int7, p7, p6, p5, p4, p3, p2, p1, g0);
or G0_make (G0, G0_int1, G0_int2, G0_int3, G0_int4, G0_int5, G0_int6, G0_int7, g7);

and G1_int1_make (G1_int1, p15, g14);
and G1_int2_make (G1_int2, p15, p14, g13);
and G1_int3_make (G1_int3, p15, p14, p13, g12);
and G1_int4_make (G1_int4, p15, p14, p13, p12, g11);
and G1_int5_make (G1_int5, p15, p14, p13, p12, p11, g10);
and G1_int6_make (G1_int6, p15, p14, p13, p12, p11, p10, g9);
and G1_int7_make (G1_int7, p15, p14, p13, p12, p11, p10, p9, g8);
or G1_make (G1, G1_int1, G1_int2, G1_int3, G1_int4, G1_int5, G1_int6, G1_int7, g15);

and G2_int1_make (G2_int1, p23, g22);
and G2_int2_make (G2_int2, p23, p22, g21);
and G2_int3_make (G2_int3, p23, p22, p21, g20);
and G2_int4_make (G2_int4, p23, p22, p21, p20, g19);
and G2_int5_make (G2_int5, p23, p22, p21, p20, p19, g18);
and G2_int6_make (G2_int6, p23, p22, p21, p20, p19, p18, g17);
and G2_int7_make (G2_int7, p23, p22, p21, p20, p19, p18, p17, g16);
or G2_make (G2, G2_int1, G2_int2, G2_int3, G2_int4, G2_int5, G2_int6, G2_int7, g23);

and G3_int1_make (G3_int1, p31, g30);
and G3_int2_make (G3_int2, p31, p30, g29);
and G3_int3_make (G3_int3, p31, p30, p29, g28);
and G3_int4_make (G3_int4, p31, p30, p29, p28, g27);
and G3_int5_make (G3_int5, p31, p30, p29, p28, p27, g26);
and G3_int6_make (G3_int6, p31, p30, p29, p28, p27, p26, g25);
and G3_int7_make (G3_int7, p31, p30, p29, p28, p27, p26, p25, g24);
or G3_make (G3, G3_int1, G3_int2, G3_int3, G3_int4, G3_int5, G3_int6, G3_int7, g31);

and c8_int1_make (c8_int1, c0, P0);
or c8_make (c8, G0, c8_int1);

and c16_int1_make (c16_int1, c0, P0, P1);
and c16_int2_make (c16_int2, G0, P1);
or c16_make (c16, G1, c16_int1, c16_int2);

and c24_int1_make (c24_int1, c0, P0, P1, P2);
and c24_int2_make (c24_int2, G0, P1, P2);
and c24_int3_make (c24_int3, G1, P2);
or c24_make (c24, G2, c24_int1, c24_int2, c24_int3);

and c32_int1_make (c32_int1, c0, P0, P1, P2, P3);
and c32_int2_make (c32_int2, G0, P1, P2, P3);
and c32_int3_make (c32_int3, G1, P2, P3);
and c32_int4_make (c32_int4, G2, P3);
or c32_make (c32, G3, c32_int1, c32_int2, c32_int3, c32_int4);

endmodule