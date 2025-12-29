module control_unit (  //all of them are signalssss except opcode and op
    input      [5:0]  opcode      ,
    output reg        reg_write   ,   
    output reg        reg_dst     ,   
    output reg        alu_src     ,   
    output reg        branch      ,   
    output reg        mem_write   , 
    output reg        mem_read    ,   
    output reg        mem_to_reg  ,   
    output reg  [1:0] alu_op      ,
    output reg        jump         
);
initial
 begin
                reg_write  = 1'b0  ;
                reg_dst    = 1'b1  ;
                alu_src    = 1'b0  ;
                branch     = 1'b0  ;
                mem_write  = 1'b0  ;
                mem_read   = 1'b0   ;
                mem_to_reg = 1'b0  ;
                alu_op     = 2'b00 ;
                jump       = 1'b0  ;   
            end
    


    always @(*) begin
        case (opcode)
            6'd0:begin   //R TYPE INS
                reg_write  = 1'b1   ;
                reg_dst    = 1'b1   ;
                alu_src    = 1'b0   ;
                branch     = 1'b0   ;
                mem_write  = 1'b0   ;
                mem_read   = 1'b0   ;
                mem_to_reg = 1'b0   ;
                alu_op     = 2'b10  ;
                jump       = 1'b0   ;
            end 
            6'd35:begin                  //0010 0011 load
                reg_write  = 1'b1  ;
                reg_dst    = 1'b0  ;
                alu_src    = 1'b1  ;
                branch     = 1'b0  ;
                mem_write  = 1'b0  ;
                mem_read   = 1'b1  ;
                mem_to_reg = 1'b1  ;
                alu_op     = 2'b00 ;
                jump       = 1'b0  ;
            end
            6'd43:begin       //STORE INS
                reg_write  = 1'b0  ;
                reg_dst    = 1'b0  ;
                alu_src    = 1'b1  ;
                branch     = 1'b0  ;
                mem_write  = 1'b1  ;
                mem_read   = 1'b0  ;
                mem_to_reg = 1'b0  ;
                alu_op     = 2'b00 ;
                jump       = 1'b0  ;
            end
            6'd4:begin                 //branch
                reg_write  = 1'b0  ;
                reg_dst    = 1'b0  ;
                alu_src    = 1'b0  ;
                branch     = 1'b1  ;
                mem_read   = 1'b0   ;
                mem_write  = 1'b0  ;
                mem_to_reg = 1'b0  ;
                alu_op     = 2'b01 ;
                jump       = 1'b0  ;
            end

            6'd2:begin                    // jump
                reg_write  = 1'b0  ;
                reg_dst    = 1'b0  ;
                alu_src    = 1'b0  ;
                branch     = 1'b0  ;
                mem_write  = 1'b0  ;
                mem_read   = 1'b0  ;
                mem_to_reg = 1'b0  ;
                alu_op     = 2'b00 ;
                jump       = 1'b1  ;
            end
            default: begin
                reg_write  = 1'b0  ;
                reg_dst    = 1'b1  ;
                alu_src    = 1'b0  ;
                branch     = 1'b0  ;
                mem_write  = 1'b0  ;
                mem_read   = 1'b0  ;
                mem_to_reg = 1'b0  ;
                alu_op     = 2'b00 ;
                jump       = 1'b0  ;   
            end
        endcase
    end

endmodule
/*
control_unit CONTROL(
    .opcode(Op_Code1)     ,  //6 bits ins[31:26] ,0 Rtype,35 lw,43 sw,4 beq,2 jump
    .reg_write (reg_write1)  ,   //=1  write in reg file,=0 no writing like sw and branch
    .reg_dst (reg_dst1)    ,  //=1 use rd like Rtype,=0 use rt lw and addi 
    .alu_src  (alu_src1)   ,  //=1 alu hase lw,sw,addi,=0 Rtype
    .branch  (branch1)    ,   //=1 it is branch,=0 not branch
    . mem_write  (mem_write1) , //=1 write in memory like sw,=0 others
    . mem_read   (mem_read1) ,  //=1 read from memory like sw,=0 others
    . mem_to_reg (mem_to_reg1) , //=1 write in reg from memory lw,=0 write from ALU r type  
    . alu_op (alu_op1)     ,
    . jump   (jump1)      //=1 if it jump,=0 if not
);
*/