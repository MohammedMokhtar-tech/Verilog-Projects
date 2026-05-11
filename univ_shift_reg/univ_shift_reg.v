module univ_shift_reg(
    input clk, clr, 
    input [1:0] s, 
    input [3:0] I, 
    output [3:0] A
);
    
    wire [3:0] mux_out;

    mux4x1 m0 (.i({I[0], A[1], 1'b0, A[0]}), .s(s), .y(mux_out[0]));
    d_ff   d0 (.d(mux_out[0]), .clk(clk), .clr(clr), .q(A[0]));

    mux4x1 m1 (.i({I[1], A[2], A[0], A[1]}), .s(s), .y(mux_out[1]));
    d_ff   d1 (.d(mux_out[1]), .clk(clk), .clr(clr), .q(A[1]));

    mux4x1 m2 (.i({I[2], A[3], A[1], A[2]}), .s(s), .y(mux_out[2]));
    d_ff   d2 (.d(mux_out[2]), .clk(clk), .clr(clr), .q(A[2]));

    mux4x1 m3 (.i({I[3], 1'b0, A[2], A[3]}), .s(s), .y(mux_out[3]));
    d_ff   d3 (.d(mux_out[3]), .clk(clk), .clr(clr), .q(A[3]));

endmodule

module d_ff(input d, clk, clr, output reg q);
    always @(posedge clk or negedge clr) begin
        if (!clr) q <= 1'b0;
        else q <= d;
    end
endmodule