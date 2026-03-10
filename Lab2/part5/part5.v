
module bcd_7seg_behavioral (
    input      [3:0] bcd,
    output reg [6:0] display 
);
    always @(*) begin
        case(bcd)
            4'd0: display = 7'b1000000;
            4'd1: display = 7'b1111001;
            4'd2: display = 7'b0100100;
            4'd3: display = 7'b0110000;
            4'd4: display = 7'b0011001;
            4'd5: display = 7'b0010010;
            4'd6: display = 7'b0000010;
            4'd7: display = 7'b1111000;
            4'd8: display = 7'b0000000;
            4'd9: display = 7'b0011000; 
            default: display = 7'b1111111; 
        endcase
    end
endmodule


module part5 (
    input  [8:0] SW,
    output [6:0] HEX5, 
    output [6:0] HEX3, 
    output [6:0] HEX1, 
    output [6:0] HEX0  
);

   
    wire [3:0] A  = SW[7:4];
    wire [3:0] B  = SW[3:0];
    wire       c0 = SW[8];

    
    reg [4:0] T0; 
    reg [3:0] Z0;
    reg       c1;
    reg [3:0] S0;
    reg [3:0] S1;

    
    always @(*) begin
        
        T0 = A + B + c0;
        
        
        if (T0 > 9) begin
            Z0 = 4'd10;
            c1 = 1'b1;
        end else begin
            Z0 = 4'd0;
            c1 = 1'b0;
        end
        
        
        S0 = T0 - Z0; 
        S1 = {3'b000, c1}; 
    end

    
    bcd_7seg_behavioral disp_A  (.bcd(A),  .display(HEX5));
    bcd_7seg_behavioral disp_B  (.bcd(B),  .display(HEX3));
    bcd_7seg_behavioral disp_S1 (.bcd(S1), .display(HEX1));
    bcd_7seg_behavioral disp_S0 (.bcd(S0), .display(HEX0));

endmodule