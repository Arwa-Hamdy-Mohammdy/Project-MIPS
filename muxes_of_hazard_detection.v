module muxes_of_hazard_detection(
    // inputs from control unit
    input        reg_write,
    input        reg_dst,
    input        alu_src,
    input        branch,
    input        mem_write,
    input        mem_read,
    input        mem_to_reg,
    input  [1:0] alu_op,
    input        jump,

    // hazard signal
    input        hazard_detect_out,

    // outputs to datapath
    output reg        reg_write_out,
    output reg        reg_dst_out,
    output reg        alu_src_out,
    output reg        branch_out,
    output reg        mem_write_out,
    output reg  mem_read_out,
    output reg        mem_to_reg_out,
    output reg [1:0]  alu_op_out,
    output reg        jump_out
);

initial  begin
        // Hazard detected ? insert NOP (stall)
        reg_write_out  = 1'b0;
        reg_dst_out    = 1'b0;
        alu_src_out    = 1'b0;
        branch_out     = 1'b0;
        mem_write_out  = 1'b0;
        mem_read_out   = 1'b0;
        mem_to_reg_out = 1'b0;
        alu_op_out     = 2'b00;
        jump_out       = 1'b0;
    end

always @(*) begin
    if (hazard_detect_out == 0) begin
        // No hazard ? pass control signals normally
        reg_write_out  = reg_write;
        reg_dst_out    = reg_dst;
        alu_src_out    = alu_src;
        branch_out     = branch;
        mem_write_out  = mem_write;
	mem_read_out   = mem_read;
        mem_to_reg_out = mem_to_reg;
        alu_op_out     = alu_op;
        jump_out       = jump;
    end
    else begin
        // Hazard detected ? insert NOP (stall)
        reg_write_out  = 1'b0;
        reg_dst_out    = 1'b0;
        alu_src_out    = 1'b0;
        branch_out     = 1'b0;
        mem_write_out  = 1'b0;
mem_read_out   = 1'b0;
        mem_to_reg_out = 1'b0;
        alu_op_out     = 2'b00;
        jump_out       = 1'b0;
    end
end

endmodule

