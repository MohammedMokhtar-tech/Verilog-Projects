`timescale 1ns/1ps
module serial_adder_tb();
    reg clk, clr;
    reg [3:0] A, B;
    wire [3:0] Sum;

    serial_adder uut (
        .clk(clk), 
        .clr(clr), 
        .A(A), 
        .B(B), 
        .Sum(Sum)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin

        clr = 0; A = 4'b0000; B = 4'b0000;
        #15 clr = 1;

        A = 4'b0101; B = 4'b0011;
        #50; 

        A = 4'b0111; B = 4'b0010;
        #50;

        $display("Simulation for Serial Adder Finished");
        $stop; 
    end
endmodule