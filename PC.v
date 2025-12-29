module pc_reg (
    input        clk,
    input [31:0] pc_next,
    input        pc_write,
    output reg [31:0] pc,
input reset
);

// initialize PC
initial begin
    pc = 32'b0;

end

// update PC on negative edge of clock


always @(posedge clk or posedge reset) begin
    if (reset)
        pc <= 32'b0;
    else if (pc_write)
        pc <= pc_next;
end


endmodule
