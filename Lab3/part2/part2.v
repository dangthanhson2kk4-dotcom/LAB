module part2 (
    input [1:0] SW,
    output [0:0] LEDR
);
    wire D, Clk, S, R, S_g, R_g, Qa, Qb /* synthesis keep */;
    
    assign D = SW[0];
    assign Clk = SW[1];
    
    // Mạch NAND chéo theo Figure 6
    assign S = D;
    assign R = ~D;
    assign S_g = ~(S & Clk);
    assign R_g = ~(R & Clk);
    assign Qa = ~(S_g & Qb);
    assign Qb = ~(R_g & Qa);
    
    assign LEDR[0] = Qa;
endmodule