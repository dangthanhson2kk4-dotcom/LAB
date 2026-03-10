`timescale 1ns / 1ps

module part1_tb();

    
    reg  [7:0] sw_reg;      
    wire [6:0] hex0_wire;   
    wire [6:0] hex1_wire;

    
    part1 uut (
        .SW(sw_reg),
        .HEX0(hex0_wire),
        .HEX1(hex1_wire)
    );

    
    initial begin
        
        $display("Time\t SW_HEX1\t HEX1_Out\t SW_HEX0\t HEX0_Out");
        $monitor("%t\t %b\t %b\t %b\t %b", $time, sw_reg[7:4], hex1_wire, sw_reg[3:0], hex0_wire);

      
        sw_reg = 8'h00;
        #20; 

        
        
        $display("\n--- Testing HEX0 (0-15) ---");
        repeat (16) begin
            #10; 
            sw_reg[3:0] = sw_reg[3:0] + 1'b1;
        end

        
        #50;
        sw_reg = 8'h00;
        $display("\n--- Testing HEX1 (0-15) ---");
        repeat (16) begin
            #10;
            sw_reg[7:4] = sw_reg[7:4] + 1'b1;
        end

        #50;
        $display("\nKet thuc mo phong.");
        $stop; 
    end

endmodule