`timescale 1ns/1ps
module three_decade_counter_tb();
    reg clk, clr;
    wire [3:0] units, tens, hundreds;

    three_decade_counter uut (
        .clk(clk), 
        .clr(clr), 
        .units(units), 
        .tens(tens), 
        .hundreds(hundreds)
    );

    initial clk = 0;
    always #1 clk = ~clk; 

    initial begin
        clr = 0; #5 clr = 1;

        #500; 

        $display("Current Count: %d%d%d", hundreds, tens, units);
        $stop;
    end
endmodule