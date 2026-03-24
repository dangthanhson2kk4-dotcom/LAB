`timescale 1ns/1ps
module part1_tb();
    reg Clk, R, S;
    wire Q;

    part1 uut (.Clk(Clk), .R(R), .S(S), .Q(Q));

    initial begin
        // Khởi tạo trạng thái [cite: 72]
        Clk = 1; R = 1; S = 0; #40;
        Clk = 0; R = 0; S = 0; #40;
        
        // Cấp S = 1
        Clk = 1; R = 0; S = 1; #40;
        Clk = 0; R = 0; S = 0; #40;
        
        // Thử R và S cùng lúc (lưu ý: trạng thái cấm của RS Latch)
        Clk = 1; R = 1; S = 1; #40;
        
        $stop;
    end
endmodule