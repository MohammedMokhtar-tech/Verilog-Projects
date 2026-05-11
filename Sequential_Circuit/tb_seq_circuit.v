module tb_seq_circuit();
    reg x, Clock;
    wire A, B, y;

    seq_circuit uut ( .x(x), .Clock(Clock), .A(A), .B(B), .y(y) );

    initial begin
        Clock = 0;
        forever #5 Clock = ~Clock;
    end

    initial begin
        $monitor("Time=%t | x=%b State(A,B)=%b%b Out_y=%b", $time, x, A, B, y);
        // ------------------
        x = 0; #10;
        x = 1; #10;
        x = 0; #10;
        x = 1; #10;
        #40 $finish;
    end
endmodule