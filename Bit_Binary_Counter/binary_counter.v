module binary_counter (input Clock, input reset, output reg [2:0] A);
    always @(posedge Clock or posedge reset) begin
        if (reset) 
            A <= 3'b000;
        else begin
            A[0] <= ~A[0];
            A[1] <= A[0] ? ~A[1] : A[1];
            A[2] <= (A[0] & A[1]) ? ~A[2] : A[2];
        end
    end
endmodule