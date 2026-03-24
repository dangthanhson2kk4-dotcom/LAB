`timescale 1ns/1ps
module part3_tb();
    reg [1:0] SW;
    wire [0:0] LEDR;

    part3 uut (.SW(SW), .LEDR(LEDR));

    initial begin
        SW = 2'b00; #10;
        
        // Chuyển D lên 1, Clk vẫn 0 (Master nhận, Slave chưa nhận)
        SW[0] = 1; #10;
        
        // Clk lên 1 (Master khóa, Slave nhận từ Master -> Q = 1)
        SW[1] = 1; #10;
        
        // Thử thay đổi D khi Clk = 1 (Slave không đổi do Master đang khóa)
        SW[0] = 0; #10;
        
        SW[1] = 0; #10;
        
        $stop;
    end
endmodule