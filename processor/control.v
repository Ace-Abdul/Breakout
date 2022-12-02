module control (sub, shift_or_not, use_add, x1, x2, x3);
input x1, x2, x3;
wire w1, w2, w3, w4, w5, nx1, nx2, nx3;
output sub, shift_or_not, use_add;
nand subint (w1, x2, x3); 

and submake(sub, w1, x1); 

not nx1_make (nx1, x1); 

not nx2_make (nx2, x2); 

not nx3_make (nx3, x3); 

and shiftint1 (w2, x1, nx2, nx3); 

and shiftint2 (w3, nx1, x2, x3); 

or shiftmake (shift_or_not, w2, w3); 
 
and uaint1 (w4, x1, x2, x3); 

and uaint2 (w5, nx1, nx2, nx3); 

nor uamake (use_add, w4, w5);
endmodule