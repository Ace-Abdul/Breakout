module bypass_logic (dxma, dmwa, dxmb, dmwb, xmwdata, dx_ir, xm_ir, mw_ir);
input[31:0] dx_ir, xm_ir, mw_ir;
output dxma, dmwa, dxmb, dmwb, xmwdata;

wire[4:0] alu_a_register, alu_b_register, xm_write_dest, mw_write_dest;
wire dx_is_r, xm_is_r, mw_is_r, mw_jal_int, xm_jal_int, mw_jal, xm_jal, are_we_writing_mw, are_we_writing_xm, mw_addi_int, xm_addi_int, mw_addi, xm_addi, mw_lw_int, xm_lw_int, mw_lw, xm_lw, are_we_writing_xm_int, are_we_writing_mw_int, not_to_zero_xm, not_to_zero_mw;

assign alu_a_register[4:0] = dx_ir[21:17];
nor is_dx_r_type (dx_is_r, dx_ir[31], dx_ir[30], dx_ir[29], dx_ir[28], dx_ir[27]);
assign alu_b_register[4:0] = dx_is_r ? dx_ir[16:12] : dx_ir[26:22];

nor is_mw_r_type (mw_is_r, mw_ir[31], mw_ir[30], mw_ir[29], mw_ir[28], mw_ir[27]);
nor is_mw_jal_int (mw_jal_int, mw_ir[31], mw_ir[30], mw_ir[29]);
and is_mw_jal (mw_jal, mw_jal_int, mw_ir[28], mw_ir[27]);
nor is_mw_addi_int (mw_addi_int, mw_ir[31], mw_ir[30], mw_ir[28]);
and is_mw_addi (mw_addi, mw_addi_int, mw_ir[29], mw_ir[27]);
nor is_mw_lw_int (mw_lw_int, mw_ir[31], mw_ir[29], mw_ir[28], mw_ir[27]);
and is_mw_lw (mw_lw, mw_lw_int, mw_ir[30]);

nor is_xm_r_type (xm_is_r, xm_ir[31], xm_ir[30], xm_ir[29], xm_ir[28], xm_ir[27]);
nor is_xm_jal_int (xm_jal_int, xm_ir[31], xm_ir[30], xm_ir[29]);
and is_xm_jal (xm_jal, xm_jal_int, xm_ir[28], xm_ir[27]);
nor is_xm_addi_int (xm_addi_int, xm_ir[31], xm_ir[30], xm_ir[28]);
and is_xm_addi (xm_addi, xm_addi_int, xm_ir[29], xm_ir[27]);
nor is_xm_lw_int (xm_lw_int, xm_ir[31], xm_ir[29], xm_ir[28], xm_ir[27]);
and is_xm_lw (xm_lw, xm_lw_int, xm_ir[30]);

assign mw_write_dest[4:0] = mw_jal ? 5'b11111 : mw_ir[26:22];
or get_are_we_writing_mw (are_we_writing_mw_int, mw_is_r, mw_jal, mw_addi, mw_lw);
assign xm_write_dest[4:0] = xm_jal ? 5'b11111 : xm_ir[26:22];
or get_are_we_writing_xm (are_we_writing_xm_int, xm_is_r, xm_jal, xm_addi, xm_lw);

or not_to_zero_plz_xm (not_to_zero_xm, xm_write_dest[4], xm_write_dest[3], xm_write_dest[2], xm_write_dest[1], xm_write_dest[0]);
or not_to_zero_plz_mw (not_to_zero_mw, mw_write_dest[4], mw_write_dest[3], mw_write_dest[2], mw_write_dest[1], mw_write_dest[0]);
and stuff_xm (are_we_writing_xm, are_we_writing_xm_int, not_to_zero_xm);
and stuff_mw (are_we_writing_mw, are_we_writing_mw_int, not_to_zero_mw);

assign dxma = are_we_writing_xm ? (alu_a_register == xm_write_dest) : 1'b0;
assign dxmb = are_we_writing_xm ? (alu_b_register == xm_write_dest) : 1'b0;
assign dmwa = are_we_writing_mw ? (alu_a_register == mw_write_dest) : 1'b0;
assign dmwb = are_we_writing_mw ? (alu_b_register == mw_write_dest) : 1'b0;
assign xmwdata = are_we_writing_mw ? (xm_ir[26:22] == mw_write_dest) : 1'b0;

endmodule