module tri_state_buffer(
    output [7:0] F,
    input [7:0] A, 
    input en
);
    assign F = (en == 1'b1) ? A : 8'bz;

endmodule