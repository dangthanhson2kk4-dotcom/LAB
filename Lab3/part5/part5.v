// Module giải mã 7 thanh
module hex_decoder (input [3:0] hex, output reg [6:0] seg);
    always @(*) begin
        case (hex)
            4'h0: seg = 7'b1000000;
            4'h1: seg = 7'b1111001;
            4'h2: seg = 7'b0100100;
            4'h3: seg = 7'b0110000;
            4'h4: seg = 7'b0011001;
            4'h5: seg = 7'b0010010;
            4'h6: seg = 7'b0000010;
            4'h7: seg = 7'b1111000;
            4'h8: seg = 7'b0000000;
            4'h9: seg = 7'b0010000;
            4'hA: seg = 7'b0001000;
            4'hB: seg = 7'b0000011;
            4'hC: seg = 7'b1000110;
            4'hD: seg = 7'b0100001;
            4'hE: seg = 7'b0000110;
            4'hF: seg = 7'b0001110;
            default: seg = 7'b1111111;
        endcase
    end
endmodule

// Module Top Part 5
module part5 (
    input [7:0] SW,
    input [1:0] KEY,    // KEY0: Reset (Active-low), KEY1: Clock
    output [6:0] HEX5, HEX4, HEX3, HEX2, HEX1, HEX0,
    output [0:0] LEDR
);
    reg [7:0] A;
    wire [7:0] B = SW;
    wire [8:0] Sum = A + B; // Cộng 8-bit, bit thứ 9 là Cout
    
    // Thanh ghi lưu A
    always @(posedge KEY[1] or negedge KEY[0]) begin
        if (!KEY[0])
            A <= 8'b0;
        else
            A <= SW;
    end

    // Gán Cout
    assign LEDR[0] = Sum[8];

    // Giải mã hiển thị
    hex_decoder h5 (.hex(Sum[7:4]), .seg(HEX5)); // Tổng S (cao)
    hex_decoder h4 (.hex(Sum[3:0]), .seg(HEX4)); // Tổng S (thấp)
    
    hex_decoder h3 (.hex(A[7:4]), .seg(HEX3));   // A (cao)
    hex_decoder h2 (.hex(A[3:0]), .seg(HEX2));   // A (thấp)
    
    hex_decoder h1 (.hex(B[7:4]), .seg(HEX1));   // B (cao)
    hex_decoder h0 (.hex(B[3:0]), .seg(HEX0));   // B (thấp)
endmodule