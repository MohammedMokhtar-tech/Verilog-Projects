module tb_Multiplier();
    reg [1:0] A, B;
    wire [3:0] P;
    Multiplier_2bit uut (A, B, P);
    initial begin
        A = 2'b10; B = 2'b11; #10;
        A = 2'b11; B = 2'b11; #10; 
        A = 2'b01; B = 2'b10; #10;
    end
endmodule