// 1. Full Adder Component
module FA(input x, y, z, output s, c);
    assign s = x ^ y ^ z;
    assign c = (x & y) | (x & z) | (y & z);
endmodule

// 2. D Flip-Flop for Carry storage
module DFF(input d, clk, clr, output reg q);
    always @(posedge clk or negedge clr) begin
        if (!clr) q <= 1'b0;
        else q <= d;
    end
endmodule

// 3. Top Module: Serial Adder
module serial_adder(input clk, clr, input [3:0] A, B, output [3:0] Sum);
    wire [3:0] wire_s;
    wire [4:0] carry;

    assign carry[0] = 1'b0; // البداية بدون Carry
    assign Sum = wire_s;

    // Structural Instantiation: ربط بوابات الجمع لكل بت
    genvar i;
    generate
        for (i = 0; i < 4; i = i + 1) begin : adder_gen
            FA fa_inst (A[i], B[i], carry[i], wire_s[i], carry[i+1]);
        end
    endgenerate
    
    // تخزين الـ Carry الأخير في الـ DFF كما هو مطلوب
    DFF dff_inst (carry[4], clk, clr, ); 
endmodule