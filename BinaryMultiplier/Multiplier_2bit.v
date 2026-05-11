module Multiplier_2bit (
    input [1:0] A, B,
    output [3:0] P
);
    wire w1, w2, w3, w4;
    assign P[0] = A[0] & B[0];
    assign w1 = A[1] & B[0];
    assign w2 = A[0] & B[1];
    assign w3 = A[1] & B[1];
    wire ha1_sum, ha1_carry;
    assign ha1_sum = w1 ^ w2; 
    assign ha1_carry = w1 & w2;
    wire ha2_sum, ha2_carry;
    assign ha2_sum = w3 ^ ha1_carry;
    assign ha2_carry = w3 & ha1_carry;
    assign P[1] = ha1_sum;
    assign P[2] = ha2_sum;
    assign P[3] = ha2_carry;
endmodule