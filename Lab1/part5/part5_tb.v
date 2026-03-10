`timescale 1ns / 1ps
module part5_tb;
    reg [9:0] sw_tb;
    wire [0:6] h3, h2, h1, h0;

    part5 uut (sw_tb, , h3, h2, h1, h0);

    initial begin
        
        sw_tb[7:0] = 8'b00011011; 
        
        sw_tb[9:8] = 2'b00; #20; 
        sw_tb[9:8] = 2'b01; #20; 
        sw_tb[9:8] = 2'b10; #20; 
        sw_tb[9:8] = 2'b11; #20; 
        $finish;
    end
endmodule