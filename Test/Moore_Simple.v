module Prob (x1, x2, clk, rst, y);
    input x1, x2, clk, rst;
    output reg y;  // Make y a reg

    reg state;
    parameter S0 = 1'b0, S1 = 1'b1;

    always @ (posedge clk, negedge rst)
    begin
        if (rst == 0) begin
            state <= S0;
            y <= 1'b0;
        end
        else begin
            case (state)
                S0: begin
                    if (x1 == x2) begin
                        state <= S1;
                        y <= 1'b1;  // Output goes high in S1
                    end
                    else begin
                        state <= S0;
                        y <= 1'b0;
                    end
                end
                S1: begin
                    state <= S0;
                    y <= 1'b0;  // Output goes low after one cycle
                end
            endcase
        end
    end
endmodule