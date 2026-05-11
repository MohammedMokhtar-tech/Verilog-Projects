module tb_binary_counter();
    reg Clock, reset;
    wire [2:0] A;

    binary_counter uut ( .Clock(Clock), .reset(reset), .A(A) );

    initial begin
        Clock = 0;
        forever #5 Clock = ~Clock;
    end

    initial begin
        $monitor("Time=%t | Reset=%b Count_A=%d (%b)", $time, reset, A, A);
        // ------------------
        reset = 1; #12;
        reset = 0;
        #100;
        $finish;
    end
endmodule