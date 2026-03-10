`timescale 1ns / 1ps

module part2_tb;

    
    reg [9:0] sw_tb;
    wire [9:0] ledr_tb;

    
    part2 uut (
        .SW(sw_tb),
        .LEDR(ledr_tb)
    );

    initial begin
        $display("--- Bat dau mo phong Part 2 (MUX 4-bit) ---");
        $monitor("Time=%0t | S(SW9)=%b | X(SW3-0)=%h | Y(SW7-4)=%h | LEDR3-0=%h", 
                 $time, sw_tb[9], sw_tb[3:0], sw_tb[7:4], ledr_tb[3:0]);

        
        sw_tb[9]   = 1'b0;      
        sw_tb[3:0] = 4'hA;      
        sw_tb[7:4] = 4'h5;      
        #20;

        
        sw_tb[9]   = 1'b1;      
        #20;

        
        sw_tb[3:0] = 4'hF;      
        #20;

        
        sw_tb[7:4] = 4'h0;      
        #20;

        
        sw_tb[9]   = 1'b0;
        #20;

        $display("--- Ket thuc mo phong ---");
        $finish;
    end

endmodule