
module bcd_7seg (
    input  [3:0] bcd,
    output [6:0] display
);
    wire x3 = bcd[3], x2 = bcd[2], x1 = bcd[1], x0 = bcd[0];
    assign display[0] = (~x3 & ~x2 & ~x1 & x0) | (~x3 & x2 & ~x1 & ~x0); 
    assign display[1] = (~x3 & x2 & ~x1 & x0) | (~x3 & x2 & x1 & ~x0); 
    assign display[2] = (~x3 & ~x2 & x1 & ~x0);                         
    assign display[3] = (~x3 & ~x2 & ~x1 & x0) | (~x3 & x2 & ~x1 & ~x0) | (~x3 & x2 & x1 & x0); 
    assign display[4] = (~x3 & x0) | (~x3 & x2 & ~x1) | (~x2 & ~x1 & x0); 
    assign display[5] = (~x3 & ~x2 & x0) | (~x3 & ~x2 & x1) | (~x3 & x1 & x0); 
    assign display[6] = (~x3 & ~x2 & ~x1) | (~x3 & x2 & x1 & x0);       
endmodule


module full_adder (
    input a, b, ci,
    output s, co
);
    wire a_xor_b = a ^ b;
    assign s = a_xor_b ^ ci;
    assign co = (~a_xor_b & b) | (a_xor_b & ci);
endmodule


module rca_4bit (
    input  [3:0] A, B,
    input  cin,
    output [3:0] S,
    output cout
);
    wire c1, c2, c3;
    full_adder FA0 (.a(A[0]), .b(B[0]), .ci(cin), .s(S[0]), .co(c1));
    full_adder FA1 (.a(A[1]), .b(B[1]), .ci(c1),  .s(S[1]), .co(c2));
    full_adder FA2 (.a(A[2]), .b(B[2]), .ci(c2),  .s(S[2]), .co(c3));
    full_adder FA3 (.a(A[3]), .b(B[3]), .ci(c3),  .s(S[3]), .co(cout));
endmodule


module part4 (
    input  [8:0] SW,
    output [6:0] HEX5, 
    output [6:0] HEX3, 
    output [6:0] HEX1, 
    output [6:0] HEX0, 
    output [9:0] LEDR  
);
    
    wire [3:0] X = SW[7:4];
    wire [3:0] Y = SW[3:0];
    wire cin     = SW[8];

    
    wire err_X = X[3] & (X[2] | X[1]);
    wire err_Y = Y[3] & (Y[2] | Y[1]);
    assign LEDR[9] = err_X | err_Y;
    assign LEDR[8:5] = 4'b0000; 

    
    wire [3:0] S_bin;
    wire Cout_bin;
    rca_4bit adder_step1 (
        .A(X), .B(Y), .cin(cin), 
        .S(S_bin), .cout(Cout_bin)
    );

    
    assign LEDR[3:0] = S_bin;
    assign LEDR[4]   = Cout_bin;

    
    wire z_adj;
    assign z_adj = Cout_bin | (S_bin[3] & (S_bin[2] | S_bin[1]));

    
    wire [3:0] bcd_unit;
    wire unused_cout;
    wire [3:0] adj_value = {1'b0, z_adj, z_adj, 1'b0}; 

    rca_4bit adder_step2 (
        .A(S_bin), .B(adj_value), .cin(1'b0), 
        .S(bcd_unit), .cout(unused_cout)
    );

    
    bcd_7seg disp_X (.bcd(X), .display(HEX5));
    bcd_7seg disp_Y (.bcd(Y), .display(HEX3));
    bcd_7seg disp_S0 (.bcd(bcd_unit), .display(HEX0));

    
    assign HEX1[0] = z_adj;
    assign HEX1[1] = 1'b0;
    assign HEX1[2] = 1'b0;
    assign HEX1[3] = z_adj;
    assign HEX1[4] = z_adj;
    assign HEX1[5] = z_adj;
    assign HEX1[6] = 1'b1;

endmodule