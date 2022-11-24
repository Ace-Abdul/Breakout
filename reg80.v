/* 
    @Author:        Ahmed "Ace" Abdulrahman
    Date Created:   10/03/2022
    Description:    80-bit register module
*/

module reg80(out80, in80, clk, rst, regWE);
    input   clk, rst, regWE;
    input   [79:0] in80;
    output  [79:0] out80;

    genvar r;
    generate
        for(r = 0; r < 80; r = r + 1 ) begin: loop1
            dffe_ref register_(.q(out80[r]), .d(in80[r]), .clk(clk), .en(regWE), .clr(rst));
        end
    endgenerate
endmodule