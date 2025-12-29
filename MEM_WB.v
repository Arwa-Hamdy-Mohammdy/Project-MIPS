module MEM_WB_Pipeline_Module (
    input  wire        clk,

    // -------- Control Signals (Inputs) --------
    input  wire        Regwrite_Input,
    input  wire        MemtoReg_Input,

    // -------- Register Destination (Input) --------
    input  wire [4:0]  EX_MEM_RD,

    // -------- Data Inputs --------
    input  wire [31:0] Data_Memory_Output_IN,
    input  wire [31:0] ALU_Output_IN,

    // -------- Control Signals (Outputs) --------
    output reg         Regwrite_Output,
    output reg         MemtoReg_Output,

    // -------- Register Outputs --------
    output reg [4:0]   MEM_WB_reg,
 

    // -------- Data Outputs --------
    output reg [31:0]  Data_Memory_Output_to_MUX,
    output reg [31:0]  ALU_Output_to_MUX
);

always @(posedge clk) begin
    // Control
    Regwrite_Output               <= Regwrite_Input;
    MemtoReg_Output               <= MemtoReg_Input;

    // Register forwarding + pipeline
    MEM_WB_reg             <= EX_MEM_RD;
    
    // Data
    Data_Memory_Output_to_MUX     <= Data_Memory_Output_IN;
    ALU_Output_to_MUX             <= ALU_Output_IN;
end

endmodule