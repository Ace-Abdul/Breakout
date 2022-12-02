module is_less_than (less_than, inputA, inputB, subbed_value);
input [31:0] inputA, inputB, subbed_value;
wire isLessThan_int, isLessThan_int2, isLessThan_int3, isLessThan_int4, isLessThan_int5, b_pos, a_pos;
output less_than;

assign isLessThan_int = subbed_value[31];
not b_pos_make (b_pos, inputB[31]);
and isLessThan_int2_make (isLessThan_int2, b_pos, inputA[31]);
or isLessThan_int3_make (isLessThan_int3, isLessThan_int, isLessThan_int2);
not a_pos_make (a_pos, inputA[31]);
and isLessThan_int4_make (isLessThan_int4, a_pos, inputB[31]);
not isLessThan_int5_make (isLessThan_int5, isLessThan_int4);
and isLessThan_make (less_than, isLessThan_int3, isLessThan_int5);
endmodule