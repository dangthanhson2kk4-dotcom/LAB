
module bcd_7seg (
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


module part6 (
    input  [5:0] SW,   
    output [6:0] HEX1, 
    output [6:0] HEX0  
);

    wire [3:0] tens; 
    wire [3:0] ones; 

    
    assign tens = SW / 10; 
    assign ones = SW % 10; 

    
    bcd_7seg disp_tens (.bcd(tens), .display(HEX1));
    bcd_7seg disp_ones (.bcd(ones), .display(HEX0));

endmodule