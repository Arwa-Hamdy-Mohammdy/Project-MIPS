module ALU_control(  
    input  [1:0] ALU_op,  //ins type
    input  [5:0] funct,   //func field in R type
    output reg [3:0] ALU_contrl
);

always @(*) begin
    // Default
    ALU_contrl = 4'b0000;

    if (ALU_op == 2'b00)               // LW or SW
        ALU_contrl =  4'b0010;          // ADD
    else if (ALU_op == 2'b01)          // BEQ
        ALU_contrl = 4'b0110;          // SUB
    else if (ALU_op == 2'b10) begin    // R-type
        case (funct)
            6'b100000: ALU_contrl = 4'b0010; // ADD
            6'b100010: ALU_contrl = 4'b0110; // SUB
            6'b100100: ALU_contrl = 4'b0000; // AND
            6'b100101: ALU_contrl = 4'b0001; // OR
            6'b101010: ALU_contrl = 4'b0111; // SLT
            default:   ALU_contrl = 4'bxxxx; // Undefined
        endcase
    end
end

endmodule

/*
ALU_control ALU_control1(  //decide which operation will take place
    .ALU_op(alu_op_out),  //main control unit
    .funct(Function_Code2), //ins[5:0] only for rtype
    .ALU_contrl(ALU_contrl_out) //final output to ALU
);
*/