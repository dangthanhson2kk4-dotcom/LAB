`timescale 1ns / 1ps

module part2_tb();

    
    reg  [3:0] sw_in;
    wire [6:0] hex0_out;
    wire [6:0] hex1_out;

    
    part2 uut (
        .SW(sw_in),
        .HEX0(hex0_out),
        .HEX1(hex1_out)
    );

    integer i;

    initial begin
        
        $display("-------------------------------------------------");
        $display(" SW(Dec) | SW(Bin) |  HEX1 (d1)  |  HEX0 (d0)  ");
        $display("-------------------------------------------------");

        
        for (i = 0; i < 16; i = i + 1) begin
            sw_in = i;
            #10; 
            
           
            $display("   %2d    |   %b  |   %b   |   %b  ", 
                     i, sw_in, hex1_out, hex0_out);
        end
        
        $display("-------------------------------------------------");
        $display("Mo phong ket thuc.");
        $stop;
    end

endmodule