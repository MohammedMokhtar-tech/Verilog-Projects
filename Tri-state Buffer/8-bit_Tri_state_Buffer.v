module tri_state_switch_8_bit (
    input  [7:0] in_path,
    input en,
    output [7:0] out_path
);
bufif1 
Bit_0 (out_path[0], in_path[0], en),
Bit_1 (out_path[1], in_path[1], en),
Bit_2 (out_path[2], in_path[2], en),
Bit_3 (out_path[3], in_path[3], en),
Bit_4 (out_path[4], in_path[4], en),
Bit_5 (out_path[5], in_path[5], en),
Bit_6 (out_path[6], in_path[6], en),
Bit_7 (out_path[7], in_path[7], en);
endmodule