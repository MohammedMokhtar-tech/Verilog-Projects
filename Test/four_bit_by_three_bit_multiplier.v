module multiplier_3x4 (
    input [2 : 0] A,
    input [3 : 0] B,
    output [6 : 0] C
);
    wire [3 : 0] p0 ,p1 , p2;
assign p0 = {A[0]&B[3], A[0]&B[2],A[0]&B[1] ,A[0]&B[0] };
assign p1 = {A[1]&B[3], A[1]&B[2],A[1]&B[1] ,A[1]&B[0] };
assign p1 = {A[2]&B[3], A[2]&B[2],A[2]&B[2] ,A[2]&B[0] };
    wire [4 : 0] sum1;
    wire [4 : 0] sum2;
assign sum1 = p1 + {1'b0 ,p0[3 : 1]};
assign sum2 = p1 + sum1[4 : 1];
assign C[0] = p0[0];   
    assign C[1] = sum1[0];    
    assign C[5:2] = sum2[3:0];
    assign C[6] = sum2[4];    

endmodule