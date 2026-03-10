`timescale 1ns / 1ps  

module part1_tb;

    reg [9:0] sw_tb;
    
    wire [9:0] ledr_tb;

    
    part1 uut (
        .SW(sw_tb),
        .LEDR(ledr_tb)
    );

    
    initial begin
        
        $display("Bat dau mo phong...");
        $monitor("Time=%0t | SW=%b | LEDR=%b", $time, sw_tb, ledr_tb);

        
        sw_tb = 10'b0000000000;
        #20; 

       
        sw_tb = 10'b0000000111;
        #20;

        
        sw_tb = 10'b1010101010;
        #20;

        
        sw_tb = 10'b1111111111;
        #20;

        $display("Ket thuc mo phong.");
        $finish; 
    end

endmodule