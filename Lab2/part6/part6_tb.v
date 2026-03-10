`timescale 1ns / 1ps

module part6_tb();

    
    reg  [5:0] SW;
    wire [6:0] HEX1;
    wire [6:0] HEX0;

    
    part6 uut (
        .SW(SW),
        .HEX1(HEX1),
        .HEX0(HEX0)
    );

    
    integer i;

    initial begin
        $display("----------------------------------------");
        $display(" SW(Bin) | SW(Dec) | Tens BCD | Ones BCD");
        $display("----------------------------------------");

        
        for (i = 0; i < 64; i = i + 1) begin
            SW = i;
            #10; 
            
            $display("  %6b |   %2d    |   %4b   |   %4b", 
                     SW, SW, uut.tens, uut.ones);
        end

        $display("----------------------------------------");
        $display("Mo phong hoan tat.");
        $stop;
    end

endmodule