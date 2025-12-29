module EX_MEM (
    input  wire        clk,                 // Clock signal for pipeline register

    // ------ Control Signals (Inputs) ------
    // Write Back control signals from ID/EX stage
    input  wire        RegWrite_Input,        // Enables register write in WB stage
    input  wire        MemtoReg_Input,        // Selects memory data or ALU result for WB

    // Memory access control signals
    input  wire        MemRead_Input,         // Enables memory read (lw)
    input  wire        MemWrite_Input,        // Enables memory write (sw)

    // ------ Register Destination (Input) ------
    input  wire [4:0]  ID_EX_MUX,              // Destination register number after RegDst MUX

    // ------ Data Inputs ------
    input  wire [31:0] ALU_Result_Input,       // ALU result (address or arithmetic result)
    input  wire [31:0] RT_32_Bit_Input,         // Data to be written to memory (from RT register)

    // ------ Control Signals (Outputs) ------
    // Write Back control signals to MEM/WB stage
    output reg         RegWrite_Output,         // Register write enable forwarded to next stage
    output reg         MemtoReg_Output,         // Memory-to-register select forwarded to WB

    // Memory access control signals to MEM stage
    output reg         MemRead_Output,          // Memory read enable forwarded to MEM stage
    output reg         MemWrite_Output,         // Memory write enable forwarded to MEM stage

    // ------ Forwarding + Write Back Outputs ------
    output reg [4:0]   EX_MEM_RD,               // Destination register number for forwarding/WB

    // ------ Data Outputs ------
    output reg [31:0]  ALU_Result_Output,       // ALU result forwarded to memory stage
    output reg [31:0]  RT_32_Bit_Output         // Data forwarded to memory for store instructions
);

always @(posedge clk) begin
    // Latch control signals on rising clock edge
    RegWrite_Output   <= RegWrite_Input;        // Pass RegWrite to next pipeline stage
    MemtoReg_Output   <= MemtoReg_Input;        // Pass MemtoReg to next pipeline stage
    MemRead_Output    <= MemRead_Input;         // Pass MemRead to memory stage
    MemWrite_Output   <= MemWrite_Input;        // Pass MemWrite to memory stage

    // Latch destination register for forwarding and write-back
    EX_MEM_RD         <= ID_EX_MUX;              // Store destination register number

    // Latch data values
    ALU_Result_Output <= ALU_Result_Input;       // Store ALU computation result
    RT_32_Bit_Output  <= RT_32_Bit_Input;        // Store RT register data for memory write
end

endmodule
