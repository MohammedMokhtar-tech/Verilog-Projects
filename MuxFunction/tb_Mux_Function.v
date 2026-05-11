module tb_Mux_Function();
    reg A, B, C, D;
    wire F;

    Mux_Function uut (A, B, C, D, F);

    initial begin
        $monitor("ABC=%b, D=%b -> F=%b", {A,B,C}, D, F);
        {A,B,C,D} = 4'b0000;
        repeat(15) #10 {A,B,C,D} = {A,B,C,D} + 1;
    end
endmodule