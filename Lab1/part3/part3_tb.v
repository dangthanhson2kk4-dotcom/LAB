`timescale 1ns / 1ps

module mux4to1_2bit_tb;
    reg [9:0] sw_tb;
    wire [1:0] ledr_tb;

    
    mux4to1_2bit uut (
        .SW(sw_tb),
        .LEDR(ledr_tb)
    );

    initial begin
        
        sw_tb[1:0] = 2'b01; 
        sw_tb[3:2] = 2'b10; 
        sw_tb[5:4] = 2'b11; 
        sw_tb[7:6] = 2'b00; 

        
        sw_tb[9:8] = 2'b00; #20; 
        sw_tb[9:8] = 2'b01; #20; 
        sw_tb[9:8] = 2'b10; #20; 
        sw_tb[9:8] = 2'b11; #20;

        $finish;
    end
endmodule