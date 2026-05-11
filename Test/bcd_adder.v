module bcd_adder (
    output[3:0]sum , out_carry,
    input[3:0]Addend ,augend,
    input carry_in
);
wire [2:0]c,
wire Z1 , Z2 ,Z4 ,Z8 ,carry_out
Full_Adder F1 (Z1 ,out_carry[0], Addend[0], augend[0] ,carry_in);
Full_Adder F2 (Z2 ,out_carry[1], Addend[1], augend[1] ,carry_in);
Full_Adder F3 (Z4 ,out_carry[2], Addend[2], augend[2] ,carry_in);
Full_Adder F4 (Z8 ,out_carry[3], Addend[3], augend[3] ,carry_in);
    
endmodule