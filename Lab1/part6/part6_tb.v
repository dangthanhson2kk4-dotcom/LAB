`timescale 1ns / 1ps

module part6_tb;
    
    reg [9:7] sw_tb;
    wire [0:6] h5, h4, h3, h2, h1, h0;

    
    part6 uut (
        .SW(sw_tb),
        .HEX5(h5), .HEX4(h4), .HEX3(h3), 
        .HEX2(h2), .HEX1(h1), .HEX0(h0)
    );

    initial begin
        $display("--- Bat dau mo phong Part VI: Xoay chu tren 6 HEX ---");
        $monitor("Time=%0t | SW[9:7]=%b | HEX5..0 hien thi chuoi xoay", $time, sw_tb);

        
        
        
        sw_tb = 3'b000; #20;

        
        sw_tb = 3'b001; #20;

        
        sw_tb = 3'b010; #20;

        
        sw_tb = 3'b011; #20;

        
        sw_tb = 3'b100; #20;

        
        sw_tb = 3'b101; #20;

        $display("--- Ket thuc mo phong ---");
        $finish;
    end
endmodule