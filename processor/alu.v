module alu (data_operandA, data_operandB, ctrl_ALUopcode, ctrl_shiftamt, data_result, isNotEqual, isLessThan, overflow);
input [31:0] data_operandA, data_operandB;
input [4:0] ctrl_ALUopcode, ctrl_shiftamt;
wire [31:0] added_value, b_not, subbed_value, anded_value, orred_value, left_shifted_value, right_shifted_value;
wire carry_out_add, carry_out_sub, overflow_add, overflow_sub;
output [31:0] data_result;
output isNotEqual, isLessThan, overflow;

whole_adder get_add_result (added_value, carry_out_add, data_operandA, data_operandB, 1'b0);
bitwise_not get_b_not (b_not, data_operandB);
whole_adder get_sub_result (subbed_value, carry_out_sub, data_operandA, b_not, 1'b1);

bitwise_or get_or_result (orred_value, data_operandA, data_operandB);
bitwise_and get_and_result (anded_value, data_operandA, data_operandB);
logical_left get_sll_result (left_shifted_value, data_operandA, ctrl_shiftamt);

arith_right get_sra_result (right_shifted_value, data_operandA, ctrl_shiftamt);

mux_32 choose_output (data_result, ctrl_ALUopcode, added_value, subbed_value, anded_value, orred_value, left_shifted_value, right_shifted_value, data_operandA, data_operandA, data_operandA, data_operandA, data_operandA, data_operandA, data_operandA, data_operandA, data_operandA, data_operandA, data_operandA, data_operandA, data_operandA, data_operandA, data_operandA, data_operandA, data_operandA, data_operandA, data_operandA, data_operandA, data_operandA, data_operandA, data_operandA, data_operandA, data_operandA, data_operandA);

are_equal are_they_equal (isNotEqual, subbed_value);

is_less_than is_it_less (isLessThan, data_operandA, data_operandB, subbed_value);

is_overflow is_error_add (overflow_add, data_operandA, data_operandB, added_value);
is_overflow is_error_sub (overflow_sub, data_operandA, b_not, subbed_value);
mux_2_single_bit get_ov (overflow, ctrl_ALUopcode[0], overflow_add, overflow_sub);

endmodule