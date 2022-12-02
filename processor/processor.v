/**
 * READ THIS DESCRIPTION!
 *
 * This is your processor module that will contain the bulk of your code submission. You are to implement
 * a 5-stage pipelined processor in this module, accounting for hazards and implementing bypasses as
 * necessary.
 *
 * Ultimately, your processor will be tested by a master skeleton, so the
 * testbench can see which controls signal you active when. Therefore, there needs to be a way to
 * "inject" imem, dmem, and regfile interfaces from some external controller module. The skeleton
 * file, Wrapper.v, acts as a small wrapper around your processor for this purpose. Refer to Wrapper.v
 * for more details.
 *
 * As a result, this module will NOT contain the RegFile nor the memory modules. Study the inputs 
 * very carefully - the RegFile-related I/Os are merely signals to be sent to the RegFile instantiated
 * in your Wrapper module. This is the same for your memory elements. 
 *
 *
 */
module processor(
    // Control signals
    clock,                          // I: The master clock
    reset,                          // I: A reset signal

    // Imem
    address_imem,                   // O: The address of the data to get from imem
    q_imem,                         // I: The data from imem

    // Dmem
    address_dmem,                   // O: The address of the data to get or put from/to dmem
    data,                           // O: The data to write to dmem
    wren,                           // O: Write enable for dmem
    q_dmem,                         // I: The data from dmem

    // Regfile
    ctrl_writeEnable,               // O: Write enable for RegFile
    ctrl_writeReg,                  // O: Register to write to in RegFile
    ctrl_readRegA,                  // O: Register to read from port A of RegFile
    ctrl_readRegB,                  // O: Register to read from port B of RegFile
    data_writeReg,                  // O: Data to write to for RegFile
    data_readRegA,                  // I: Data from port A of RegFile
    data_readRegB                   // I: Data from port B of RegFile
	 
	);

	// Control signals
	input clock, reset;
	
	// Imem
    output [31:0] address_imem;
	input [31:0] q_imem;

	// Dmem
	output [31:0] address_dmem, data;
	output wren;
	input [31:0] q_dmem;

	// Regfile
	output ctrl_writeEnable;
	output [4:0] ctrl_writeReg, ctrl_readRegA, ctrl_readRegB;
	output [31:0] data_writeReg;
	input [31:0] data_readRegA, data_readRegB;

    wire[31:0] xm_reg_in_1, xm_reg_in_1_int, xm_reg_in_2, xm_reg_in_3, pc_reg_in_1, fd_reg_in_1, fd_reg_in_2, dx_reg_in_1, dx_reg_in_2, dx_reg_in_3, dx_reg_in_4, continue_mult_ir, data_result_mult, exception_ir, alu_out_res_2_int, alu_out_res_2_int2, alu_out_res_2_int3, alu_out_res_3, alu_out_res_4, ir_xm_in, dx_reg_a, dx_reg_b, dx_reg_ir, pc_reg_in, fd_reg_in, pos_jump_loc, jump_loc_int, jump_loc, pc_reg_in_without_jump, break_from_eq, pc_reg_out, fd_reg_pc, irvalue, dx_aval, dx_bval, ir_val_dx, dx_reg_pc, extended_immediate, extended_target, alu_input_b, alu_input_1_int, alu_input_1, alu_input_2_int, alu_input_2, alu_out_res, alu_out_res_2, o_xm, b_xm, ir_xm, o_mw, d_mw, ir_mw, sign_extend_int;
    wire[4:0] non_alu_op, final_op, ctrl_readRegB_int;
    wire mult_going_int, continue_md, mult_going, nready, ctrl_mult_int, ctrl_mult, ctrl_div_int, ctrl_div, data_exception_mult, data_resultRDY, is_jump, fd_bex_int, fd_bex, is_bex, is_bne, is_jal, is_jr, is_blt, use_bne, use_blt_int, use_blt, use_bex, jump_to_pc_n, do_we_jump, w2, w1, use_rt, not_op_0, not_op_1, not_op_2, not_op_3, not_op_4, is_addi, is_sw, is_lw, use_imm, alu_out_ine, alu_out_ilt, alu_out_ovf, alu_ins, sub_ins, stor_int, addi_int, mw_is_alu,
    lw_int_mw, lw_mw, is_addi_2, mw_jal_int, mw_jal, dxma, dmwa, dxmb, dmwb, xmwdata, stall, nstall, jump_or_stall, exception_1, exception_2, exception_3, is_add_ex, is_sub_ex, ex1, ex2, ex3, ex4, ex5, is_setx_int, is_setx, is_exception;

    assign pc_reg_in_1 = mult_going ? pc_reg_out : pc_reg_in;

    pc_register pc_reg (pc_reg_in_1, clock, reset, nstall, 1'b1, pc_reg_out);
    whole_adder pc_increment(pc_reg_in_without_jump, w1, 32'b1, pc_reg_out, 1'b0);

	assign address_imem = pc_reg_out;

    and get_is_jump (is_jump, not_op_0, not_op_1, not_op_2, not_op_3, ir_val_dx[27]);
    and get_is_bne (is_bne, not_op_0, not_op_1, not_op_2, ir_val_dx[28], not_op_4);
    and get_is_jal (is_jal, not_op_0, not_op_1, not_op_2, ir_val_dx[28], ir_val_dx[27]);
    and get_is_jr (is_jr, not_op_0, not_op_1, ir_val_dx[29], not_op_3, not_op_4);
    and get_is_blt (is_blt, not_op_0, not_op_1, ir_val_dx[29], ir_val_dx[28], not_op_4);
    and get_is_bex (is_bex, ir_val_dx[31], not_op_1, ir_val_dx[29], ir_val_dx[28], not_op_4);
    
    and get_use_bex (use_bex, (dx_bval != 32'b0), is_bex);
    and get_use_bne (use_bne, is_bne, alu_out_ine);
    not get_use_blt_int (use_blt_int, alu_out_ilt);
    and get_use_blt (use_blt, is_blt, use_blt_int, alu_out_ine);

    or get_jump_to_pc_n (jump_to_pc_n, use_bne, use_blt);

    whole_adder get_pos_jump_loc (pos_jump_loc, w2, dx_reg_pc, extended_immediate, 1'b0);

    assign jump_loc_int = jump_to_pc_n ? pos_jump_loc : extended_target;
    assign jump_loc = is_jr ? alu_input_2 : jump_loc_int;

    or get_do_we_jump (do_we_jump, is_jump, use_bne, is_jal, is_jr, use_blt, use_bex);

    assign pc_reg_in = do_we_jump ? jump_loc : pc_reg_in_without_jump;

    assign fd_reg_in = do_we_jump ? 32'b0 : q_imem;

    assign fd_reg_in_1 = mult_going ? fd_reg_pc : pc_reg_in_without_jump;
    assign fd_reg_in_2 = mult_going ? irvalue : fd_reg_in;

    fd_register fd_reg (fd_reg_in_1, fd_reg_in_2, clock, reset, nstall, 1'b1, fd_reg_pc, irvalue);
    nor get_fd_bex_int (fd_bex_int, irvalue[30], irvalue[27]);
    and get_fd_bex (fd_bex, fd_bex_int, irvalue[31], irvalue[29], irvalue[28]);

    nor want_rt(use_rt, irvalue[31], irvalue[30], irvalue[29], irvalue[28], irvalue[27]);

    assign ctrl_readRegA = irvalue[21:17];
    assign ctrl_readRegB_int = use_rt ? irvalue[16:12] : irvalue[26:22];
    assign ctrl_readRegB = fd_bex ? 5'b11110 : ctrl_readRegB_int;

    or get_jump_or_stall (jump_or_stall, do_we_jump, stall);
    assign dx_reg_a = jump_or_stall ? 32'b0 : data_readRegA;
    assign dx_reg_b = jump_or_stall ? 32'b0 : data_readRegB;
    assign dx_reg_ir = jump_or_stall ? 32'b0 : irvalue;

    assign dx_reg_in_1 = mult_going ? dx_reg_pc : fd_reg_pc;
    assign dx_reg_in_2 = mult_going ? alu_input_1 : dx_reg_a;
    assign dx_reg_in_3 = mult_going ? alu_input_2 : dx_reg_b;
    assign continue_mult_ir[31:7] = ir_val_dx[31:7];
    assign continue_mult_ir[6:0] = 7'b1111100;
    assign dx_reg_in_4 = mult_going ? continue_mult_ir : dx_reg_ir;

    dx_register dx_reg (dx_reg_in_1, dx_reg_in_2, dx_reg_in_3, dx_reg_in_4, clock, reset, 1'b1, 1'b1, dx_reg_pc, dx_aval, dx_bval, ir_val_dx);

    assign sign_extend_int[31:15] = ir_val_dx[16:0];
    assign sign_extend_int[14:0] = 15'b0;
    arith_right sign_extend_immediate (extended_immediate, sign_extend_int, 5'b01111);

    assign extended_target [31:27] = dx_reg_pc [31:27];
    assign extended_target [26:0] = ir_val_dx [26:0];

    not get_not_op_1(not_op_1, ir_val_dx[30]);
    not get_not_op_2(not_op_2, ir_val_dx[29]);
    not get_not_op_3(not_op_3, ir_val_dx[28]);
    not get_not_op_4(not_op_4, ir_val_dx[27]);
    not get_not_op_0(not_op_0, ir_val_dx[31]);
    and get_addi (is_addi, not_op_0, not_op_1, ir_val_dx[29], not_op_3, ir_val_dx[27]);
    and get_sw (is_sw, not_op_0, not_op_1, ir_val_dx[29], ir_val_dx[28], ir_val_dx[27]);
    and get_lw (is_lw, not_op_0, ir_val_dx[30], not_op_2, not_op_3, not_op_4);
    or get_use_imm (use_imm, is_addi, is_sw, is_lw);

    mux_2 get_2nd_alu_in (alu_input_b, use_imm, alu_input_2, extended_immediate);

    nor is_this_alu_ins (alu_ins, ir_val_dx[31], ir_val_dx[30], ir_val_dx[29], ir_val_dx[28], ir_val_dx[27]);
    or is_this_sub_ins (sub_ins, is_bne, is_blt, is_bex);
    assign non_alu_op [4:0] = sub_ins ? 5'b00001 : 5'b00000;
    assign final_op [4:0] = alu_ins ? ir_val_dx[6:2] : non_alu_op;

    nor get_ctrl_mult_int (ctrl_mult_int, ir_val_dx[6], ir_val_dx[5], ir_val_dx[2]);
    and get_ctrl_mult (ctrl_mult, ctrl_mult_int, ir_val_dx[4], ir_val_dx[3], alu_ins);

    and get_continue_md (continue_md, ir_val_dx[6], ir_val_dx[5], ir_val_dx[4], ir_val_dx[3], ir_val_dx[2], alu_ins);

    nor get_ctrl_div_int (ctrl_div_int, ir_val_dx[6], ir_val_dx[5]);
    and get_ctrl_div (ctrl_div, ctrl_div_int, ir_val_dx[4], ir_val_dx[3], ir_val_dx[2], alu_ins);

    or get_mult_going_int (mult_going_int, ctrl_mult, ctrl_div, continue_md);
    and get_mult_going (mult_going, mult_going_int, nready);

    not get_nready (nready, data_resultRDY);

    multdiv multiplier_divider (alu_input_1, alu_input_2, ctrl_mult, ctrl_div, clock, data_result_mult, data_exception_mult, data_resultRDY);

    assign alu_input_1_int = dmwa ? data_writeReg : dx_aval;
    assign alu_input_1 = dxma ? o_xm : alu_input_1_int;

    assign alu_input_2_int = dmwb ? data_writeReg : dx_bval;
    assign alu_input_2 = dxmb ? o_xm : alu_input_2_int;

    alu processor_alu(alu_input_1, alu_input_b, final_op, ir_val_dx[11:7], alu_out_res, alu_out_ine, alu_out_ilt, alu_out_ovf);
    and get_exception_2 (ex2, is_addi, alu_out_ovf);
    and get_exception_1 (ex1, alu_ins, alu_out_ovf, is_add_ex);
    and get_exception_3 (ex3, alu_ins, alu_out_ovf, is_sub_ex);
    and get_exception_4 (ex4, alu_ins, data_exception_mult, mult_going, data_resultRDY);

    nor get_is_add (is_add_ex, ir_val_dx[11], ir_val_dx[10], ir_val_dx[9], ir_val_dx[8], ir_val_dx[7]);
    nor get_is_sub (is_sub_ex, ir_val_dx[11], ir_val_dx[10], ir_val_dx[9], ir_val_dx[8], is_add_ex);

    nor get_is_setx_int (is_setx_int, ir_val_dx[30], ir_val_dx[28]);
    and get_is_setx (is_setx, is_setx_int, ir_val_dx[31], ir_val_dx[29], ir_val_dx[27]);

    assign alu_out_res_4 = is_setx ? extended_target : alu_out_res_3;

    assign alu_out_res_3 = is_jal ? dx_reg_pc : alu_out_res_2;

    or get_is_exception (is_exception, ex1, ex2, ex3, ex4, is_setx);

    assign alu_out_res_2_int = ex1 ? 32'b1 : alu_out_res;
    assign alu_out_res_2_int2 = ex2 ? 32'd2 : alu_out_res_2_int;
    assign alu_out_res_2_int3 = ex3 ? 32'd3 : alu_out_res_2_int2;
    assign alu_out_res_2 = ex4 ? 32'd4 : alu_out_res_2_int2;

    assign exception_ir = 32'b00000111100000000000000000000000;
    assign ir_xm_in = is_exception ? exception_ir : ir_val_dx;

    assign xm_reg_in_1_int = (data_resultRDY && continue_md) ? data_result_mult : alu_out_res_4;

    assign xm_reg_in_1 = mult_going ? 32'b0 : xm_reg_in_1_int;
    assign xm_reg_in_2 = mult_going ? 32'b0 : alu_input_2;
    assign xm_reg_in_3 = mult_going ? 32'b0 : ir_xm_in;


    xm_register xm_reg(xm_reg_in_1, xm_reg_in_2, xm_reg_in_3, clock, reset, 1'b1, 1'b1, o_xm, b_xm, ir_xm);

    assign address_dmem = o_xm;
    assign data = xmwdata ? data_writeReg : b_xm;

    nor get_stor_word_int (stor_int, ir_xm[31], ir_xm[30]);
    and get_is_stor (wren, stor_int, ir_xm[29], ir_xm[28], ir_xm[27]);

    mw_register mw_reg (o_xm, q_dmem, ir_xm, clock, reset, 1'b1, 1'b1, o_mw, d_mw, ir_mw);

    nor write_enable_int_1 (mw_is_alu, ir_mw[31], ir_mw[30], ir_mw[29], ir_mw[28], ir_mw[27]);
    nor get_lw_int_mw (lw_int_mw, ir_mw[31], ir_mw[29], ir_mw[28], ir_mw[27]);
    and get_lw_mw (lw_mw, ir_mw[30], lw_int_mw);
    not get_addi_int (addi_int, ir_mw[28]);
    and get_is_addi_2 (is_addi_2, addi_int, ir_mw[29], ir_mw[27]);
    nor get_mw_jal_int (mw_jal_int, ir_mw[31], ir_mw[30], ir_mw[29]);
    and get_mw_jal (mw_jal, mw_jal_int, ir_mw[28], ir_mw[27]);

    or get_whether_write_reg_2 (ctrl_writeEnable, lw_mw, mw_is_alu, is_addi_2, mw_jal);

    assign data_writeReg = lw_mw ? d_mw : o_mw;
    assign ctrl_writeReg[4:0] =  mw_jal ? 5'b11111 : ir_mw[26:22];

    bypass_logic bypassing (dxma, dmwa, dxmb, dmwb, xmwdata, ir_val_dx, ir_xm, ir_mw);
    stall_logic stalling (stall, irvalue, ir_val_dx);
    not get_nstall (nstall, stall);

endmodule
