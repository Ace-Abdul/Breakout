module tff (q, t, clk, clr);
   input t, clk, clr;
   output q;
wire qprime, qnot, tnot, w1, w2, w3;
not tnot_make(tnot, t);
and thing1(w1, tnot, qprime);
and thing2(w2, t, qnot);
or thing3(w3, w1, w2);
dffe_ref tom(qprime, w3, clk, 1'b1, clr);
not qnot_make (qnot, qprime);
assign q = qprime;
endmodule