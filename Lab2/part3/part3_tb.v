`timescale 1ns / 1ps

module part3_tb();

    reg  [8:0] SW;
    wire [4:0] LEDR;

    
    part3 uut (
        .SW(SW),
        .LEDR(LEDR)
    );

    initial begin
        $display("-----------------------------------------------");
        $display(" cin |   A  (Dec) |   B  (Dec) | Cout | Sum (Dec)");
        $display("-----------------------------------------------");

        // Test 1: 0 + 0 + 0 = 0
        SW = 9'b0_0000_0000; #10;
        $display("  %b  | %4b  (%2d) | %4b  (%2d) |   %b  | %4b  (%2d)", 
                 SW[8], SW[7:4], SW[7:4], SW[3:0], SW[3:0], LEDR[4], LEDR[3:0], LEDR[3:0]);

        // Test 2: 5 + 3 + 0 = 8
        SW = 9'b0_0101_0011; #10;
        $display("  %b  | %4b  (%2d) | %4b  (%2d) |   %b  | %4b  (%2d)", 
                 SW[8], SW[7:4], SW[7:4], SW[3:0], SW[3:0], LEDR[4], LEDR[3:0], LEDR[3:0]);

        // Test 3: 7 + 8 + 0 = 15
        SW = 9'b0_0111_1000; #10;
        $display("  %b  | %4b  (%2d) | %4b  (%2d) |   %b  | %4b  (%2d)", 
                 SW[8], SW[7:4], SW[7:4], SW[3:0], SW[3:0], LEDR[4], LEDR[3:0], LEDR[3:0]);

        // Test 4: 15 + 1 + 0 = 16 (Hien tuong tran So nho: Cout=1, Sum=0)
        SW = 9'b0_1111_0001; #10;
        $display("  %b  | %4b  (%2d) | %4b  (%2d) |   %b  | %4b  (%2d)", 
                 SW[8], SW[7:4], SW[7:4], SW[3:0], SW[3:0], LEDR[4], LEDR[3:0], LEDR[3:0]);

        // Test 5: 10 + 10 + 1 = 21 (Cout=1, Sum=5)
        SW = 9'b1_1010_1010; #10;
        $display("  %b  | %4b  (%2d) | %4b  (%2d) |   %b  | %4b  (%2d)", 
                 SW[8], SW[7:4], SW[7:4], SW[3:0], SW[3:0], LEDR[4], LEDR[3:0], LEDR[3:0]);

        // Test 6: Gia tri max: 15 + 15 + 1 = 31 (Cout=1, Sum=15)
        SW = 9'b1_1111_1111; #10;
        $display("  %b  | %4b  (%2d) | %4b  (%2d) |   %b  | %4b  (%2d)", 
                 SW[8], SW[7:4], SW[7:4], SW[3:0], SW[3:0], LEDR[4], LEDR[3:0], LEDR[3:0]);

        $display("-----------------------------------------------");
        $stop;
    end

endmodule