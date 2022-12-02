module bit_adder (added, inA, inB, cin);
input inA, inB, cin;
output added;

xor adding (added, inA, inB, cin);

endmodule