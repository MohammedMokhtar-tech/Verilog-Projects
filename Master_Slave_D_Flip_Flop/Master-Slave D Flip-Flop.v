module d_latch (input D, input En, output reg Q);
    always @(D or En) begin
        if (En) Q <= D;
    end
endmodule

module master_slave_dff (input D, input Clk, output Q);
    wire Y;
    d_latch master (.D(D), .En(Clk), .Q(Y));
    d_latch slave (.D(Y), .En(~Clk), .Q(Q));
endmodule