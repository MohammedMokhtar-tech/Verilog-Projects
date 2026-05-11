module AND_GATE_TB ();
reg a , b;
wire c;
AND_GATE dut (
.A(a),
.B(b),
.C(c)
);
initial begin
a = 0; b =0;
#50 a = 0 ; b = 1;
#50 a = 1 ; b = 0;  
#50 a = 1 ; b = 1;
#50 $stop;
end
endmodule;