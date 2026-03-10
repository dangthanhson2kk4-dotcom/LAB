module part2 (SW, LEDR);
    input [9:0] SW;   
    output [9:0] LEDR; 

    wire s;
    wire [3:0] X, Y, M;

    
    assign s = SW[9];
    assign X = SW[3:0];
    assign Y = SW[7:4];

    
  
    assign M = (~{4{s}} & X) | ({4{s}} & Y);

    
    assign LEDR[3:0] = M;     
    assign LEDR[9] = s;       
    assign LEDR[8:4] = 5'b0;  
endmodule