module MUX_F1(
    input  [31:0] MUX_F1_in1,
    input  [31:0] MUX_F1_in2,
    input  [31:0] MUX_F1_in3,
    input  [1:0]  f1_sel,
    output reg [31:0] MUX_F1_out1
);

always @(*) begin
    case (f1_sel)
        2'b00: MUX_F1_out1 = MUX_F1_in1;
        2'b01: MUX_F1_out1 = MUX_F1_in2;
        2'b10: MUX_F1_out1 = MUX_F1_in3;
        default: MUX_F1_out1 = 32'b0; // safety
    endcase
end

endmodule


