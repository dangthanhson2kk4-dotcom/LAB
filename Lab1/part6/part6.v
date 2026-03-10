module part6 (SW, HEX5, HEX4, HEX3, HEX2, HEX1, HEX0);
    input [9:7] SW; 
    output [0:6] HEX5, HEX4, HEX3, HEX2, HEX1, HEX0;

    
    wire [2:0] d = 3'b000;
    wire [2:0] E = 3'b001;
    wire [2:0] n1 = 3'b010;
    wire [2:0] n0 = 3'b011;
    wire [2:0] b = 3'b100;

    wire [2:0] M5, M4, M3, M2, M1, M0;

    
    mux6to1 U5 (SW[9:7], b, b, d, E, n1, n0, M5);
    mux6to1 U4 (SW[9:7], b, d, E, n1, n0, b, M4);
    mux6to1 U3 (SW[9:7], d, E, n1, n0, b, b, M3);
    mux6to1 U2 (SW[9:7], E, n1, n0, b, b, d, M2);
    mux6to1 U1 (SW[9:7], n1, n0, b, b, d, E, M1);
    mux6to1 U0 (SW[9:7], n0, b, b, d, E, n1, M0);

    
    decoder3bit H5 (M5, HEX5);
    decoder3bit H4 (M4, HEX4);
    decoder3bit H3 (M3, HEX3);
    decoder3bit H2 (M2, HEX2);
    decoder3bit H1 (M1, HEX1);
    decoder3bit H0 (M0, HEX0);
endmodule


module mux6to1 (S, C0, C1, C2, C3, C4, C5, M);
    input [2:0] S, C0, C1, C2, C3, C4, C5;
    output reg [2:0] M;
    always @(*) begin
        case (S)
            3'b000: M = C0;
            3'b001: M = C1;
            3'b010: M = C2;
            3'b011: M = C3;
            3'b100: M = C4;
            3'b101: M = C5;
            default: M = 3'b100; 
        endcase
    end
endmodule


module decoder3bit (C, Display);
    input [2:0] C;
    output reg [0:6] Display;
    always @(*) begin
        case (C)
            3'b000: Display = 7'b0100001; 
            3'b001: Display = 7'b0110000; 
            3'b010: Display = 7'b1001111; 
            3'b011: Display = 7'b0000001; 
            default: Display = 7'b1111111; 
        endcase
    end
endmodule