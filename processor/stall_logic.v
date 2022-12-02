module stall_logic (stall, fd_ir, dx_ir);
input[31:0] dx_ir, fd_ir;
output stall;

wire[4:0] dx_rd, fd_rs1, fd_rs2;
wire dx_lw_int, dx_lw, fd_sw_int, fd_sw, fd_not_sw, case1, case2, c1_or_c2, case2_int, fd_is_r;

nor is_dx_lw_int (dx_lw_int, dx_ir[31], dx_ir[29], dx_ir[28], dx_ir[27]);
and is_dx_lw (dx_lw, dx_lw_int, dx_ir[30]);

assign dx_rd = dx_ir[26:22];
assign fd_rs1 = fd_ir[21:17];
nor is_fd_r_type (fd_is_r, fd_ir[31], fd_ir[30], fd_ir[29], fd_ir[28], fd_ir[27]);
assign fd_rs2[4:0] = fd_is_r ? fd_ir[16:12] : fd_ir[26:22];

nor is_fd_sw_int (fd_sw_int, fd_ir[31], fd_ir[30]);
and is_fd_sw (fd_sw, fd_sw_int, fd_ir[29], fd_ir[28], fd_ir[27]);
not is_fd_not_sw (fd_not_sw, fd_sw);

assign case1 = (fd_rs1 == dx_rd);
assign case2_int = (fd_rs2 == dx_rd);
and get_case2 (case2, case2_int, fd_not_sw);
or get_c1_or_c2 (c1_or_c2, case1, case2);
and get_stall (stall, dx_lw, c1_or_c2);


endmodule