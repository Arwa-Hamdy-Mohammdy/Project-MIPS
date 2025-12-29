module MUX_F2(
    input  [31:0] MUX_F2_in1,
    input  [31:0] MUX_F2_in2,
    input  [31:0] MUX_F2_in3,
    input  [1:0]  f2_sel,
    output reg [31:0] MUX_F2_out1
);

always @(*) begin
    case (f2_sel)
        2'b00: MUX_F2_out1 = MUX_F2_in1;
        2'b01: MUX_F2_out1 = MUX_F2_in2;
        2'b10: MUX_F2_out1 = MUX_F2_in3;
        default: MUX_F2_out1 = 32'b0; // safety
    endcase
end

endmodule