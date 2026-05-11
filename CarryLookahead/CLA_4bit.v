module CLA_4bit (
    input [3:0] A, B,
    input Cin,
    output [3:0] Sum,
    output Cout
);
    wire [3:0] P, G;
    wire [4:1] C;
    assign P = A ^ B; 
    assign G = A & B; 
    CLG clg_inst (P, G, Cin, C);
    assign Sum[0] = P[0] ^ Cin;
    assign Sum[1] = P[1] ^ C[1];
    assign Sum[2] = P[2] ^ C[2];
    assign Sum[3] = P[3] ^ C[3];
    assign Cout = C[4];
endmodule