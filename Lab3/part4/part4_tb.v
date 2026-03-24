`timescale 1ns/1ps
module part4_tb();
    reg D, Clock;
    wire Qa, Qb, Qc;

    part4 uut (.D(D), .Clock(Clock), .Qa(Qa), .Qb(Qb), .Qc(Qc));

    // Tạo xung Clock
    always #20 Clock = ~Clock;

    initial begin
        Clock = 0; D = 0; #10;
        
        // Mô phỏng timing diagram Figure 8(b)
        D = 1; #15; 
        D = 0; #15;
        D = 1; #25;
        D = 0; #20;
        
        #100 $stop;
    end
endmodule