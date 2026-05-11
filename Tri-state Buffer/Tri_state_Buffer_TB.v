`timescale 1ns / 1ps

module test_tri_state_switch_8_bit;
    wire [7:0] out_path;
    reg  [7:0] in_path;
    reg  en;
    tri_state_switch_8_bit M1 (
        .out_path(out_path), 
        .in_path(in_path), 
        .en(en)
    );

    initial begin
        in_path = 8'd9;  en = 1'b0;
        #100 in_path = 8'd9;  en = 1'b1;
        #100 in_path = 8'd1;  en = 1'b0;
        #100 in_path = 8'd1;  en = 1'b1;
        #100 in_path = 8'd11; en = 1'b0;
        #100 in_path = 8'd11; en = 1'b1;
        #100 in_path = 8'd10; en = 1'b0;
        #100 in_path = 8'd10; en = 1'b1;
        #100 in_path = 8'd7;  en = 1'b0;
        #100 in_path = 8'd7;  en = 1'b1;
        #100 in_path = 8'd5;  en = 1'b0;
        #100 in_path = 8'd5;  en = 1'b1;
        #100 in_path = 8'd4;  en = 1'b0;
        #100 in_path = 8'd4;  en = 1'b1;
        #100 in_path = 8'd13; en = 1'b0;
        #100 in_path = 8'd13; en = 1'b1;
        #100 $stop;
    end
endmodule