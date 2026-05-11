module Carry_Look_ahead_Generator (
input [1:0] A,B,
output [3:0] C
);
wire w0, w1, w2 ;
    wire carry_mid;
    assign C[0] = A[0] & B[0];
    assign w0   = A[0] & B[1];
    assign w1   = A[1] & B[0];
    assign w2   = A[1] & B[1];
half_adder HA1 (w0 , w1 , C [1] ,  carry_mid);
half_adder HA2 (w2 , carry_mid , C [2] , C [3]);
endmodule