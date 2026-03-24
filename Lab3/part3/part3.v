// Module con: Gated D Latch (không gán SW ở đây để tái sử dụng)
module d_latch_nand (input D, input Clk, output Q);
    wire S, R, S_g, R_g, Qa, Qb /* synthesis keep */;
    assign S = D;
    assign R = ~D;
    assign S_g = ~(S & Clk);
    assign R_g = ~(R & Clk);
    assign Qa = ~(S_g & Qb);
    assign Qb = ~(R_g & Qa);
    assign Q = Qa;
endmodule

// Module Top Part 3
module part3 (
    input [1:0] SW,
    output [0:0] LEDR
);
    wire D, Clk, Qm;
    
    assign D = SW[0];
    assign Clk = SW[1];
    
    // Master Latch (kích hoạt mức thấp)
    d_latch_nand master (.D(D), .Clk(~Clk), .Q(Qm));
    
    // Slave Latch (kích hoạt mức cao)
    d_latch_nand slave (.D(Qm), .Clk(Clk), .Q(LEDR[0]));
endmodule