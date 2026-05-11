module seq_circuit (input x, input Clock, output reg A, output reg B, output y);
    wire DA, DB;

    assign DA = (A & x) | (B & x);
    assign DB = (~A & x);
    assign y = (A | B) & (~x);

    always @(posedge Clock) begin
        A <= DA;
        B <= DB;
    end
endmodule