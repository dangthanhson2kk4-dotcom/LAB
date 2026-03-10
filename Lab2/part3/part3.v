
module full_adder (
    input  a,
    input  b,
    input  ci,
    output s,
    output co
);
    wire a_xor_b;
    
    
    assign a_xor_b = a ^ b;
    
    
    assign s = a_xor_b ^ ci;
    
    
    assign co = (~a_xor_b & b) | (a_xor_b & ci);

endmodule


module part3 (
    input  [8:0] SW,   
    output [4:0] LEDR  
);
    
    wire [3:0] A = SW[7:4];
    wire [3:0] B = SW[3:0];
    wire cin     = SW[8];
    
    
    wire c1, c2, c3;
    
    
    wire [3:0] S;
    wire cout;

    
    full_adder FA0 (.a(A[0]), .b(B[0]), .ci(cin), .s(S[0]), .co(c1));
    full_adder FA1 (.a(A[1]), .b(B[1]), .ci(c1),  .s(S[1]), .co(c2));
    full_adder FA2 (.a(A[2]), .b(B[2]), .ci(c2),  .s(S[2]), .co(c3));
    full_adder FA3 (.a(A[3]), .b(B[3]), .ci(c3),  .s(S[3]), .co(cout));

    assign LEDR[3:0] = S;
    assign LEDR[4]   = cout;

endmodule