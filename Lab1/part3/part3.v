module mux4to1_2bit (SW, LEDR);
    input [9:0] SW;   
    output [1:0] LEDR; 

    wire [1:0] s;
    wire [1:0] u, v, w, x;
    reg [1:0] m;

    
    assign s = SW[9:8]; 
    assign u = SW[1:0]; 
    assign v = SW[3:2]; 
    assign w = SW[5:4]; 
    assign x = SW[7:6]; 

    
    always @(*)
    begin
        case (s)
            2'b00: m = u; 
            2'b01: m = v; 
            2'b10: m = w; 
            2'b11: m = x; 
            default: m = 2'b00;
        endcase
    end

    
    assign LEDR = m;
endmodule