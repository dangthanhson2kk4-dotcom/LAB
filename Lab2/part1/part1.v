
module bcd_7seg (
    input [3:0] bcd,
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


module part1 (
    input  [7:0] SW,
    output [6:0] HEX0,
    output [6:0] HEX1
);

    
    bcd_7seg u0 (
        .bcd(SW[3:0]),
        .display(HEX0)
    );

    
    bcd_7seg u1 (
        .bcd(SW[7:4]),
        .display(HEX1)
    );

endmodule