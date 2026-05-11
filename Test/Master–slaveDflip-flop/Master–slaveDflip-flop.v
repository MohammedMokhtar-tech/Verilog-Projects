module D_latch (
input D , en ,
output reg Q , Q_
);
always @(D , en)
if (en)
 begin
    Q <= D; 
    Q_ <= !D;
end
endmodule

module Master_slave_Dflipflop (
    input D, clk,
    output Q
);
    wire Y;     
    wire clk_inv; 
    wire not_used1, not_used2; 
    assign clk_inv = !clk;
    D_latch Master (
        .D(D), 
        .en(clk), 
        .Q(Y), 
        .Q_(not_used1)
    );
    D_latch Slave (
        .D(Y), 
        .en(clk_inv), 
        .Q(Q), 
        .Q_(not_used2)
    );
endmodule
