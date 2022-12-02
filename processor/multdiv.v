module multdiv(data_operandA, data_operandB, ctrl_MULT, ctrl_DIV, clock, data_result, data_exception, data_resultRDY);

    input [31:0] data_operandA, data_operandB;
    input ctrl_MULT, ctrl_DIV, clock;
wire data_exception_mult, data_exception_div, data_resultRDY_mult, data_resultRDY_div, is_negative_a, is_negative_b, neg_ans, w1, w2, w3, full_reset, mult_ready_int, div_ready_int, mult_ready, div_ready, mult_is_ready, div_is_ready;
wire [5:0] timer;
wire [31:0] negative_a_int, negative_b_int, negative_a, negative_b, div_input_a, div_input_b, negative_div_int, negative_div_result, data_result_mult, data_result_div;
    output [31:0] data_result;
    output data_exception, data_resultRDY;
assign is_negative_a = data_operandA[31];
bitwise_not start_negative_a (negative_a_int, data_operandA);
assign is_negative_b = data_operandB[31];
bitwise_not start_negative_b (negative_b_int, data_operandB);

whole_adder get_negative_a (negative_a, w1, 32'b0, negative_a_int, 1'b1);
whole_adder get_negative_b (negative_b, w2, 32'b0, negative_b_int, 1'b1);

or get_resets (full_reset, ctrl_MULT, ctrl_DIV);
mod32_counter keep_track_count (timer, clock, full_reset);
not mult_ready_int_make(mult_ready_int, timer[4]);
not div_ready_int_make(div_ready_int, timer[5]);
nor mult_ready_make(mult_ready, timer[0], timer[1], timer[2], timer[3], mult_ready_int);
nor div_ready_make(div_ready, timer[0], timer[1], timer[2], timer[3], timer[4], div_ready_int);

mux_2 get_div_input_a (div_input_a, is_negative_a, data_operandA, negative_a);
mux_2 get_div_input_b (div_input_b, is_negative_b, data_operandB, negative_b);
xor should_div_ans_be_neg (neg_ans, is_negative_a, is_negative_b);
div do_div_things (neg_ans, div_input_a, div_input_b, ctrl_DIV, clock, data_result_div, data_exception_div, data_resultRDY_div);
mult do_mult_things (data_operandA, data_operandB, ctrl_MULT, clock, data_result_mult, data_exception_mult, data_resultRDY_mult);
and mult_is_ready_make (mult_is_ready, mult_ready, data_resultRDY_mult);
and div_is_ready_make (div_is_ready, div_ready, data_resultRDY_div);
or data_resultRDY_get (data_resultRDY, mult_is_ready, div_is_ready);
mux_2 get_result (data_result, div_is_ready, data_result_mult, data_result_div);
mux_2_single_bit get_exe (data_exception, div_is_ready, data_exception_mult, data_exception_div);

endmodule