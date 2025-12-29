module alu (
    input [31:0]       src_a         ,
    input [31:0]       src_b         ,
    input [2:0]        alu_control   ,
    output reg [31:0]  alu_result    
         
);

 always @(*) begin

    
        case (alu_control)
            3'b000: begin
                alu_result = src_a & src_b ;
            end
            3'b001: begin
                alu_result = src_a | src_b ;
            end 
            3'b010: begin
                alu_result = src_a + src_b ;
            end
      
            3'b110: begin
                alu_result = src_a - src_b ;
            end
            3'b111: begin
                alu_result = src_a < src_b ;
            end
            default: alu_result = src_a ;
        endcase
    end

endmodule
/*
alu alu1(
    .src_a  (MUX_ALU_out)        ,  //rs or forwarding comes from mux
    .src_b  (muxTOALU1)       ,    //rt or immediate value after sign extend
    .alu_control (ALU_contrl_out)   , //add or sub, or ,and ,slt
    .alu_result    (ALU_out)  //output used in calc address for store or load,, Rtype,Beq
         
);
*/