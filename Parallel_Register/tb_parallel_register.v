module tb_parallel_register();
    reg [3:0] I;
    reg Load, Clock;
    wire [3:0] A;

    parallel_register uut ( .I(I), .Load(Load), .Clock(Clock), .A(A) );

    initial begin
        Clock = 0;
        forever #5 Clock = ~Clock;
    end

    initial begin
        Load = 1; I = 4'b1011; #10;
        Load = 1; I = 4'b0101; #10;
        Load = 0; I = 4'b1111; #10;
        #20 $finish;
    end
endmodule