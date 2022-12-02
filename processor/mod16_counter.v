module mod16_counter(timer, clk, clr);
input clk, clr;
wire w1, w2, w3, t0, t1, t2, t3, t4;
output[4:0] timer;
tff thing1 (t0, 1'b1, clk, clr);
tff thing2 (t1, timer[0], clk, clr);
and t12 (w1, timer[0], timer[1]);
tff thing3 (t2, w1, clk, clr);
and t123 (w2, timer[0], timer[1], timer[2]);
tff thing4 (t3, w2, clk, clr);
and t1234 (w3, timer[0], timer[1], timer[2], timer[3]);
tff thing5 (t4, w3, clk, clr);
assign timer[0] = t0;
assign timer[1] = t1;
assign timer[2] = t2;
assign timer[3] = t3;
assign timer[4] = t4;
endmodule