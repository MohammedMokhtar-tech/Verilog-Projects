module tb_master_slave_dff();
    reg D, Clk;
    wire Q;

    master_slave_dff uut ( .D(D), .Clk(Clk), .Q(Q) );

    initial begin
        Clk = 0;
        forever #10 Clk = ~Clk;
    end

    initial begin
        $monitor("Time=%t | Clk=%b D=%b Q=%b", $time, Clk, D, Q);
        // ------------------
        D = 0; #15;
        D = 1; #20;
        D = 0; #20;
        D = 1; #20;
        #50 $finish;
    end
endmodule