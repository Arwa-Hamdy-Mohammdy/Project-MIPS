module IF_ID (
    input  wire         clk,
    input  wire         IF_ID_Write,  //0=stall from hazard detection
// for control hazard
    input  wire         Flush_Branch, 
    input  wire         Flush_Jump,
// inputs
    input  wire [31:0]  Instruction, //from instruction memory
    input  wire [31:0]  PC_Counter_Input,  //current PC
// for jump & branch & lw
    output reg  [31:0]  PC_Counter_Output,  //to ID
// for control unit
    output reg  [5:0]   Op_Code,
// for ALU control
    output reg  [5:0]   IF_ID_Function_Code,  //R TYPE
// for register
    output reg  [4:0]   Read_Register_1,  //RS
    output reg  [4:0]   Read_Register_2,  //RT
// for write back
    output reg  [4:0]   IF_ID_Rd,     //RD

// for hazard detection & forward unit
    output reg  [4:0]   IF_ID_RS, //THE same Rs but for hazard
    output reg  [4:0]   IF_ID_RT, //THE same Rt but for hazard

// for jump & branch & lw 
    output reg  [15:0]  Sign_Extend_Imm,  //16 bit from sign extend
    output reg  [25:0]  Jump_Offset       //26 bit from offset shift 2+4 bit pc

);

    always @(posedge clk) begin
        if (Flush_Branch | Flush_Jump) begin  //priority for hazard
            // On flush: insert a bubble (NOP) into IF/ID stage
            PC_Counter_Output   <= 0;
            Op_Code             <= 6'd0;
            IF_ID_Function_Code <= 6'd0;
            Read_Register_1     <= 5'd0;
            Read_Register_2     <= 5'd0;
            IF_ID_RS	        <= 5'd0;
            IF_ID_RT            <= 5'd0;
            IF_ID_Rd            <= 5'd0;
            Sign_Extend_Imm     <= 16'd0;
            Jump_Offset         <= 26'd0;

        end
        else if (IF_ID_Write) begin
            // Normal operation ? capture instruction and PC
            PC_Counter_Output   <= PC_Counter_Input;
            Op_Code             <= Instruction[31:26];
            Read_Register_1     <= Instruction[25:21];
            Read_Register_2     <= Instruction[20:16];
            IF_ID_RS            <= Instruction[25:21];
            IF_ID_RT            <= Instruction[20:16];
            IF_ID_Rd            <= Instruction[15:11];
            Sign_Extend_Imm     <= Instruction[15:0];
            Jump_Offset         <= Instruction[25:0];
            IF_ID_Function_Code <= Instruction[5:0];

        end
        // else (IF_ID_Write == 0): hold previous values ? no assignment needed (regs retain value)
    end

endmodule