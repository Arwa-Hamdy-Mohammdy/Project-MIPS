module ID_EX (
    input  wire        clk,

    // ---------------- Control Signals (Inputs) ----------------
    // Write-back
    input  wire        Regwrite_Input,  // Enable writing to register in WB stage
    input  wire        MemtoReg_Input,   // Select data for Write Back (from Memory or ALU)
    // Memory
    input  wire        MemRead_Input,  // Enable memory read (for lw instruction)
    input  wire        MemWrite_Input, // Enable memory write (for sw instruction)
    // Execute
    input  wire        RegDst_Input,  // Select destination register (R-type or I-type)
    input  wire        ALU_Src_In,  // Select ALU second operand (Register or Immediate)
    input  wire [1:0]  ALUOp_Input,  // ALU operation code (controls ALU behavior)

    // ---------------- Data + Register Info (Inputs) ----------------
    input  wire [31:0] Sign_Extend_Input,
    input  wire [31:0] Read_Data_1_Input,
    input  wire [31:0] Read_Data_2_Input,

    // For forwarding unit
    input  wire [4:0]  IF_ID_Rs,  // Destination register Rd (R-type)
    input  wire [4:0]  IF_ID_Rt,  // Function field for ALU (R-type)

    // For write-back register selection
    input  wire [4:0]  IF_ID_Rd,

    input  wire [5:0] ID_EX_functionIN,  // Pass function field to EX stage

    // ---------------- Control Signals (Outputs) ----------------
    // Write-back
    output reg         Regwrite_Output,
    output reg         MemtoReg_Output,
    // Memory
    output reg         MemRead_Output,
    output reg         MemWrite_Output,
    // Execute
    output reg         RegDst_Output,
    output reg         ALU_Src_Out,
    output reg [1:0]   ALUOp_Output,

    // ---------------- Data + Register Info (Outputs) ----------------
    output reg [31:0]  Sign_Extend_Output,
    output reg [31:0]  Read_Data_1_Output,
    output reg [31:0]  Read_Data_2_Output,

    // For forwarding unit
    output reg [4:0]   ID_EX_Rs_Fowarding,
    output reg [4:0]   ID_EX_Rt_Fowarding,

    // For write-back register selection
    output reg [4:0]   ID_EX_Rt_MUX,
    output reg [4:0]   ID_EX_Rd_MUX,
    output reg [5:0] ID_EX_functionOUT
);

always @(posedge clk) begin  //Save signals
    // ---- Control signals ----
    Regwrite_Output     <= Regwrite_Input;
    MemtoReg_Output     <= MemtoReg_Input;
    MemRead_Output      <= MemRead_Input;
    MemWrite_Output     <= MemWrite_Input;
    RegDst_Output       <= RegDst_Input;
    ALU_Src_Out         <= ALU_Src_In;
    ALUOp_Output        <= ALUOp_Input;

    // ---- Data ----
    Sign_Extend_Output  <= Sign_Extend_Input;
    Read_Data_1_Output  <= Read_Data_1_Input;
    Read_Data_2_Output  <= Read_Data_2_Input;

    // ---- Register indices ----
    ID_EX_Rs_Fowarding  <= IF_ID_Rs;
    ID_EX_Rt_Fowarding  <= IF_ID_Rt;

    // ---- Write-back register selections ----
    ID_EX_Rt_MUX        <= IF_ID_Rt;
    ID_EX_Rd_MUX        <= IF_ID_Rd;

ID_EX_functionOUT <= ID_EX_functionIN;
end

endmodule