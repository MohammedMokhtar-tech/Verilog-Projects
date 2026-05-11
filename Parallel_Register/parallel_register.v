module parallel_register (input [3:0] I, input Load, input Clock, output reg [3:0] A);
    always @(posedge Clock) begin
        if (Load)
            A <= I;
        else
            A <= A;
    end
endmodule