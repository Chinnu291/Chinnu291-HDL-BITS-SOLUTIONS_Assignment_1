module FA (input a, 
           input b, 
           input cin, 
           output cout, 
           output sum
          );
    assign sum  = a ^ b ^ cin;
    assign cout = (a & b) | (a & cin) | (b & cin);
endmodule

module top_module (
    input [3:0] x,
    input [3:0] y,
    output [4:0] sum
);

    wire [3:0] c;

    FA fa0 (.a(x[0]), .b(y[0]), .cin(1'b0), .cout(c[0]), .sum(sum[0]));
    FA fa1 (.a(x[1]), .b(y[1]), .cin(c[0]), .cout(c[1]), .sum(sum[1]));
    FA fa2 (.a(x[2]), .b(y[2]), .cin(c[1]), .cout(c[2]), .sum(sum[2]));
    FA fa3 (.a(x[3]), .b(y[3]), .cin(c[2]), .cout(c[3]), .sum(sum[3]));

    assign sum[4] = c[3];

endmodule