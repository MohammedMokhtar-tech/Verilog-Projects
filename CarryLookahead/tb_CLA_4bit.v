module tb_CLA_4bit();
    reg [3:0] A, B;
    reg Cin;
    wire [3:0] Sum;
    wire Cout;
    CLA_4bit uut (A, B, Cin, Sum, Cout);
    initial begin
        A = 4'd5; B = 4'd3; Cin = 0; #10;
        A = 4'd10; B = 4'd6; Cin = 0; #10;
        A = 4'd15; B = 4'd1; Cin = 0; #10;
    end
endmodule