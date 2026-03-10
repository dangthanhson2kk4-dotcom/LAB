module part5 (SW, LEDR, HEX3, HEX2, HEX1, HEX0);
    input [9:0] SW;
    output [9:0] LEDR;
    output [0:6] HEX3, HEX2, HEX1, HEX0;

    wire [1:0] M3, M2, M1, M0;

    
    assign LEDR = SW;

    
    
    mux_2bit_4to1 U3 (SW[9:8], SW[7:6], SW[5:4], SW[3:2], SW[1:0], M3);
    mux_2bit_4to1 U2 (SW[9:8], SW[5:4], SW[3:2], SW[1:0], SW[7:6], M2);
    mux_2bit_4to1 U1 (SW[9:8], SW[3:2], SW[1:0], SW[7:6], SW[5:4], M1);
    mux_2bit_4to1 U0 (SW[9:8], SW[1:0], SW[7:6], SW[5:4], SW[3:2], M0);

    
    char_7seg H3 (M3, HEX3);
    char_7seg H2 (M2, HEX2);
    char_7seg H1 (M1, HEX1);
    char_7seg H0 (M0, HEX0);
endmodule


module mux_2bit_4to1 (S, U, V, W, X, M);
    input [1:0] S, U, V, W, X;
    output reg [1:0] M;
    always @(*) begin
        case (S)
            2'b00: M = U;
            2'b01: M = V;
            2'b10: M = W;
            2'b11: M = X;
        endcase
    end
endmodule


module char_7seg (C, Display);
    input [1:0] C;
    output [0:6] Display;
    
    
    assign Display[0] = (C == 2'b10); 
    assign Display[1] = (C == 2'b01); 
    assign Display[2] = (C == 2'b01); 
    assign Display[3] = (C == 2'b10); 
    assign Display[4] = 0;             
    assign Display[5] = (C == 2'b10); 
    assign Display[6] = (C == 2'b10 | C == 2'b11); 
endmodule