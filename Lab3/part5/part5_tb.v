`timescale 1ns/1ps
module part5_tb();
    reg [7:0] SW;
    reg [1:0] KEY;
    wire [6:0] HEX5, HEX4, HEX3, HEX2, HEX1, HEX0;
    wire [0:0] LEDR;

    part5 uut (
        .SW(SW), .KEY(KEY),
        .HEX5(HEX5), .HEX4(HEX4), .HEX3(HEX3), .HEX2(HEX2), .HEX1(HEX1), .HEX0(HEX0),
        .LEDR(LEDR)
    );

    initial begin
        // Reset hệ thống
        KEY[0] = 0; KEY[1] = 0; SW = 8'h00; #20;
        KEY[0] = 1; #20;
        
        // Nhập A = 8'h25 và kích xung clock (KEY1)
        SW = 8'h25; #20;
        KEY[1] = 1; #20; // Cạnh lên lưu giá trị
        KEY[1] = 0; #20;
        
        // Nhập B = 8'h34 (Thay đổi SW, A giữ nguyên)
        SW = 8'h34; #40; 
        
        // Thử trường hợp có Carry-out (A = 25, B = F0)
        SW = 8'hF0; #40;

        $stop;
    end
endmodule