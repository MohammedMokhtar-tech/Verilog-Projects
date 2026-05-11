module Mux_Function (
    input A, B, C, D,
    output F
);
    wire [7:0] data_inputs;
    assign data_inputs[0] = D;       
    assign data_inputs[1] = D;       
    assign data_inputs[2] = ~D;     
    assign data_inputs[3] = 1'b0;    
    assign data_inputs[4] = 1'b0;    
    assign data_inputs[5] = D;       
    assign data_inputs[6] = 1'b1;   
    assign data_inputs[7] = 1'b1;    
    assign F = data_inputs[{A, B, C}];
endmodule