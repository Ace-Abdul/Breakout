module div(neg_ans, data_operandA, data_operandB, ctrl_DIV, clock, data_result, data_exception, data_resultRDY);

    input [31:0] data_operandA, data_operandB;
    input ctrl_DIV, clock, neg_ans;
wire [5:0] number_run;
wire [31:0] adder_input, adder_input_2_int, sub_input, adder_input_2, adder_result, new_msbs, data_result_int, negative_data_result_int, negative_data_result;
wire [63:0] starting_value, shifted_answer, new_reg_value, stored_register_value, update_to, output_stuff;
wire nres, res, do_we_sub_int, do_we_sub, do_we_shift, use_add_result, w1, w2, don, exce, exce2, new_lsb, don_int;
    output [31:0] data_result;
    output data_exception, data_resultRDY;

mod32_counter number_run_make (number_run, clock, ctrl_DIV);

or is_this_initial_int (nres, number_run[0], number_run[1], number_run[2], number_run[3], number_run[4], number_run[5]);
not is_this_initial (res, nres);

assign starting_value[31:0] = data_operandA;
assign starting_value[63:32] = 1'b0;


mux_2_64bit assign_register_initial (new_reg_value, res, update_to, starting_value);
large_register_div update_answer (new_reg_value, clock, ctrl_DIV, 1'b1, 1'b1, stored_register_value);
not do_we_sub_get (do_we_sub, stored_register_value[63]);
left_shift_1_large_div shift_the_ans(shifted_answer, stored_register_value, 1'b0);
bitwise_not get_sub_input (sub_input, data_operandB);

mux_2 get_adder_input (adder_input, do_we_sub, data_operandB, sub_input);

whole_adder get_new_bits (adder_result, w1, shifted_answer[63:32], adder_input, do_we_sub);

assign new_msbs = adder_result;
not get_new_lsb (new_lsb, adder_result[31]);

not get_33_int (don, number_run[5]);
nor is_this_final_int (data_resultRDY, number_run[0], number_run[1], number_run[2], number_run[3], number_run[4], don);

assign update_to [63:32] = new_msbs;
assign update_to [31:1] = shifted_answer[31:1];
assign update_to [0] = new_lsb;
assign data_result_int [31:1] = shifted_answer[31:1];
assign data_result_int [0] = new_lsb;


bitwise_not start_negative_div (negative_data_result_int, data_result_int);
whole_adder get_negative_data_result (negative_data_result, w2, 32'b0, negative_data_result_int, 1'b1);
mux_2 get_final_div_result (data_result, neg_ans, data_result_int, negative_data_result);

div_by_0 is_not_all_zeros(data_exception, data_operandB);
endmodule