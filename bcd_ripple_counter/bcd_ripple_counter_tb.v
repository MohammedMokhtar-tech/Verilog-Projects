`timescale 1ns/1ps
module bcd_ripple_counter_tb();
    reg count, clr;
    wire [3:0] Q;

    bcd_ripple_counter uut (.count(count), .clr(clr), .Q(Q));

    initial count = 0;
    always #5 count = ~count;

    initial begin
        clr = 0; #15 clr = 1;
        
        #150; 

        if (Q > 4'd9) 
            $display("Error: BCD counter exceeded 9!");
        else
            $display("BCD Counter working correctly");

        $stop;
    end
endmodule