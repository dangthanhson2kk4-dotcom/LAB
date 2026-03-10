`timescale 1ns / 1ps

module part4_tb;
    reg [1:0] sw_tb;
    wire [0:6] hex0_tb;

    part4 uut (.SW(sw_tb), .HEX0(hex0_tb));

    initial begin
        $monitor("SW=%b | HEX0=%b", sw_tb, hex0_tb);
        
        sw_tb = 2'b00; #20; 
        sw_tb = 2'b01; #20; 
        sw_tb = 2'b10; #20; 
        sw_tb = 2'b11; #20; 
        
        $finish;
    end
endmodule