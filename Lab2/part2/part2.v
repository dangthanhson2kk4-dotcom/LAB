
module bcd_7seg (
    input  [3:0] bcd,
    output [6:0] display
);
    wire x3 = bcd[3];
    wire x2 = bcd[2];
    wire x1 = bcd[1];
    wire x0 = bcd[0];

    assign display[0] = (~x3 & ~x2 & ~x1 & x0) | (~x3 & x2 & ~x1 & ~x0); 
    assign display[1] = (~x3 & x2 & ~x1 & x0) | (~x3 & x2 & x1 & ~x0); 
    assign display[2] = (~x3 & ~x2 & x1 & ~x0);                         
    assign display[3] = (~x3 & ~x2 & ~x1 & x0) | (~x3 & x2 & ~x1 & ~x0) | (~x3 & x2 & x1 & x0); 
    assign display[4] = (~x3 & x0) | (~x3 & x2 & ~x1) | (~x2 & ~x1 & x0); 
    assign display[5] = (~x3 & ~x2 & x0) | (~x3 & ~x2 & x1) | (~x3 & x1 & x0); 
    assign display[6] = (~x3 & ~x2 & ~x1) | (~x3 & x2 & x1 & x0);       
endmodule


module part2 (
    input  [3:0] SW,   
    output [6:0] HEX0, 
    output [6:0] HEX1  
);
    
    wire z;
    wire [3:0] A;
    wire [3:0] M;

    wire v3 = SW[3];
    wire v2 = SW[2];
    wire v1 = SW[1];
    wire v0 = SW[0];

    
    assign z = (v3 & v2) | (v3 & v1);

    
    assign A[0] = v0;
    assign A[1] = v2 & ~v1;
    assign A[2] = v2 & v1;
    assign A[3] = 1'b0;

    
    assign M[0] = (~z & v0) | (z & A[0]);
    assign M[1] = (~z & v1) | (z & A[1]);
    assign M[2] = (~z & v2) | (z & A[2]);
    assign M[3] = (~z & v3) | (z & A[3]);

    
    bcd_7seg decoder0 (
        .bcd(M),
        .display(HEX0)
    );

    
    assign HEX1[0] = z;
    assign HEX1[1] = 1'b0;
    assign HEX1[2] = 1'b0;
    assign HEX1[3] = z;
    assign HEX1[4] = z;
    assign HEX1[5] = z;
    assign HEX1[6] = 1'b1;

endmodule