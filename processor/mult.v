module mult(data_operandA, data_operandB, ctrl_MULT, clock, data_result, data_exception, data_resultRDY);

    input [31:0] data_operandA, data_operandB;
    input ctrl_MULT, clock;
wire [4:0] number_run;
wire [31:0] shifted_mult, adder_input_2_int, sub_input, adder_input_2, adder_result, new_msbs;
wire [32:0] nos;
wire [64:0] starting_value, shifted_answer, new_reg_value, stored_register_value, update_to, output_stuff;
wire nres, res, do_we_sub, do_we_shift, use_add_result, w1, don, ndon, exce, exce2, data_exception_int, data_exception_int2, a_zero, b_zero, none_zero, data_exception_int3;
    output [31:0] data_result;
    output data_exception, data_resultRDY;

mod16_counter number_run_make (number_run, clock, ctrl_MULT);

or is_this_initial_int (nres, number_run[0], number_run[1], number_run[2], number_run[3], number_run[4]);
not is_this_initial (res, nres);
assign starting_value[0] = 1'b0;
assign starting_value[32:1] = data_operandB;
assign starting_value[64:33] = 1'b0;

large_right_shift_2 shift_the_ans(shifted_answer, update_to);
mux_2_65bit assign_register_initial (new_reg_value, res, shifted_answer, starting_value);
large_register update_answer (new_reg_value, clock, ctrl_MULT, 1'b1, 1'b1, stored_register_value);

left_shift_1 shifted_mult_make (shifted_mult, data_operandA);

control get_control_values(do_we_sub, do_we_shift, use_add_result, stored_register_value[2], stored_register_value[1], stored_register_value[0]);

mux_2 get_adder_input (adder_input_2_int, do_we_shift, data_operandA, shifted_mult);

bitwise_not get_sub_input (sub_input, adder_input_2_int);
mux_2 get_adder_input_pt2 (adder_input_2, do_we_sub, adder_input_2_int, sub_input);

whole_adder get_potential_new_bits (adder_result, w1, stored_register_value[64:33], adder_input_2, do_we_sub);

mux_2 update_product_with_added_value (new_msbs, use_add_result, stored_register_value[64:33], adder_result);
or is_this_final_int (ndon, number_run[0], number_run[1], number_run[2], number_run[3]);
not is_this_final (don, ndon);
and is_it_ready (data_resultRDY, don, number_run[4]);
assign update_to [64:33] = new_msbs;
assign update_to [32:0] = stored_register_value[32:0];
large_right_shift_2 shift_the_final_ans(output_stuff, stored_register_value);
assign data_result [31:0] = output_stuff[32:1];
out_ex is_not_all_zeros(exce, output_stuff[64:32]);
bitwise_not_33 work_on_exe (nos, output_stuff[64:32]);
out_ex is_not_all_ones(exce2, nos);
and get_exceptions (data_exception_int, exce, exce2);
xor get_exceptions_again (data_exception_int2, data_operandA[31], data_operandB[31], output_stuff[64]);
div_by_0 is_a_zero (a_zero, data_operandA);
div_by_0 is_b_zero (b_zero, data_operandB);
nor is_none_zero (none_zero, a_zero, b_zero);
and get_exceptions_again_again (data_exception_int3, data_exception_int2, none_zero);
or get_ex (data_exception, data_exception_int, data_exception_int3);
endmodule