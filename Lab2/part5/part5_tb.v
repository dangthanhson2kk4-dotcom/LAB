`timescale 1ns / 1ps

module part5_tb();
    reg  [8:0] SW;
    wire [6:0] HEX5, HEX3, HEX1, HEX0;

    
    part5 uut (
        .SW(SW),
        .HEX5(HEX5), .HEX3(HEX3), .HEX1(HEX1), .HEX0(HEX0)
    );

    initial begin
        $display("-----------------------------------------------");
        $display(" c0 | A(Dec) | B(Dec) | S1 (Hex1) | S0 (Hex0) ");
        $display("-----------------------------------------------");

        // Test 1: 5 + 3 + 0 = 08 (T0 <= 9)
        SW = {1'b0, 4'd5, 4'd3}; #10;
        $display("  %b |   %d    |   %d    |     %d     |     %d    ", 
                 SW[8], SW[7:4], SW[3:0], !HEX1[0], uut.S0);

        // Test 2: 7 + 6 + 0 = 13 (T0 > 9)
        SW = {1'b0, 4'd7, 4'd6}; #10;
        $display("  %b |   %d    |   %d    |     %d     |     %d    ", 
                 SW[8], SW[7:4], SW[3:0], !HEX1[0], uut.S0);

        // Test 3: 9 + 9 + 1 = 19 (Max)
        SW = {1'b1, 4'd9, 4'd9}; #10;
        $display("  %b |   %d    |   %d    |     %d     |     %d    ", 
                 SW[8], SW[7:4], SW[3:0], !HEX1[0], uut.S0);

        $display("-----------------------------------------------");
        $stop;
    end
endmodule