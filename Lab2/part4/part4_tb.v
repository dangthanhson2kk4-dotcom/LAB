`timescale 1ns / 1ps

module part4_tb();
    reg  [8:0] SW;
    wire [6:0] HEX5, HEX3, HEX1, HEX0;
    wire [9:0] LEDR;

    part4 uut (
        .SW(SW),
        .HEX5(HEX5), .HEX3(HEX3), .HEX1(HEX1), .HEX0(HEX0),
        .LEDR(LEDR)
    );

    initial begin
        $display("-----------------------------------------------------------------");
        $display("  cin | X(Dec) | Y(Dec) | LEDR[9] (Err) |  Raw Bin  | BCD Result ");
        $display("-----------------------------------------------------------------");

        
        SW = {1'b0, 4'd3, 4'd4}; #10;
        $display("   %b  |   %d    |   %d    |       %b       |   %b_%b  |     %d%d    ", 
                 SW[8], SW[7:4], SW[3:0], LEDR[9], LEDR[4], LEDR[3:0], !HEX1[0], (LEDR[3:0] > 4'b1001 ? 4'bx : uut.bcd_unit)); 
                 

        
        SW = {1'b0, 4'd7, 4'd5}; #10;
        $display("   %b  |   %d    |   %d    |       %b       |   %b_%b  |     %d%d    ", 
                 SW[8], SW[7:4], SW[3:0], LEDR[9], LEDR[4], LEDR[3:0], !HEX1[0], uut.bcd_unit);

        
        SW = {1'b1, 4'd8, 4'd8}; #10;
        $display("   %b  |   %d    |   %d    |       %b       |   %b_%b  |     %d%d    ", 
                 SW[8], SW[7:4], SW[3:0], LEDR[9], LEDR[4], LEDR[3:0], !HEX1[0], uut.bcd_unit);

        
        SW = {1'b1, 4'd9, 4'd9}; #10;
        $display("   %b  |   %d    |   %d    |       %b       |   %b_%b  |     %d%d    ", 
                 SW[8], SW[7:4], SW[3:0], LEDR[9], LEDR[4], LEDR[3:0], !HEX1[0], uut.bcd_unit);

        
        SW = {1'b0, 4'd10, 4'd2}; #10;
        $display("   %b  |  %d   |   %d    |       %b       |   %b_%b  |   Error    ", 
                 SW[8], SW[7:4], SW[3:0], LEDR[9], LEDR[4], LEDR[3:0]);

        $display("-----------------------------------------------------------------");
        $stop;
    end
endmodule