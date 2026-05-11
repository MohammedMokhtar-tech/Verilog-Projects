// 1. المكون الأصغر: JK Flip-Flop
module jk_ff(input j, k, clk, clr, output reg q);
    always @(negedge clk or negedge clr) begin
        if (!clr) q <= 1'b0;
        else begin
            case({j,k})
                2'b01: q <= 1'b0;
                2'b10: q <= 1'b1;
                2'b11: q <= ~q;
            endcase
        end
    end
endmodule

module bcd_ripple_counter(input count, input clr, output [3:0] Q);
    wire reset_gate;
    assign reset_gate = ~(Q[1] & Q[3]); 

    jk_ff ff0(1'b1, 1'b1, count, clr & reset_gate, Q[0]);
    jk_ff ff1(1'b1, 1'b1, Q[0],   clr & reset_gate, Q[1]);
    jk_ff ff2(1'b1, 1'b1, Q[1],   clr & reset_gate, Q[2]);
    jk_ff ff3(1'b1, 1'b1, Q[2],   clr & reset_gate, Q[3]);
endmodule

module three_decade_counter(input clk, clr, output [3:0] units, tens, hundreds);
    
    bcd_ripple_counter unit_stage(clk, clr, units);
    
    bcd_ripple_counter tens_stage(units[3], clr, tens);

    bcd_ripple_counter hundreds_stage(tens[3], clr, hundreds);
endmodule