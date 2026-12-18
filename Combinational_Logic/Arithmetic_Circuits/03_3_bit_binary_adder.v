module A (
    input a,
    input b,
    input c,
    output sum,
    output carry
);
    assign sum = a^b^c;
    assign carry = (a & b) | (a & c) | (b & c);
    endmodule

module top_module( 
    input [2:0] a, b,
    input cin,
    output [2:0] cout,
    output [2:0] sum 
);  
    A fa0(.a(a[0]), .b(b[0]), .c(cin), .sum(sum[0]),.carry(cout[0]));
    A fa1(.a(a[1]), .b(b[1]), .c(cout[0]),.sum(sum[1]),.carry(cout[1]));
    A fa2(.a(a[2]), .b(b[2]), .c(cout[1]),.sum(sum[2]),.carry(cout[2]));
endmodule
