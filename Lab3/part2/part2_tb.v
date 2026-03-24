`timescale 1ns/1ps
module part2_tb();
    reg [1:0] SW;
    wire [0:0] LEDR;

    part2 uut (.SW(SW), .LEDR(LEDR));

    initial begin
        SW = 2'b00; #20; 
        
        // D=1, Clk=1 -> Q=1
        SW = 2'b11; #20;
        
        // D=1, Clk=0 -> Q=1 (Giữ nguyên)
        SW = 2'b01; #20;
        
        // D=0, Clk=1 -> Q=0
        SW = 2'b10; #20;
        
        $stop;
    end
endmodule