`timescale 1ns/1ps
module univ_shift_reg_tb();
    reg clk, clr;
    reg [1:0] s;
    reg [3:0] I;
    wire [3:0] A;

    univ_shift_reg uut (.clk(clk), .clr(clr), .s(s), .I(I), .A(A));

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        clr = 0; s = 2'b00; I = 4'b0000;
        #15 clr = 1;

        s = 2'b11; I = 4'b1010; #10;
        
        
        s = 2'b01; #20;
        
       
        s = 2'b10; #20;

        
        s = 2'b00; #10;

        $stop;
    end
endmodule