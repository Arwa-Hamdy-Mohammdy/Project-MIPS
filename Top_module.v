
module Top_Level_Module( clk , reset);
input clk ;
input reset;
wire [31 : 0] out_Mux_TO_PC_input ;
wire pc_write1 ;
wire [31 : 0] pc_out ;

wire [31 : 0] i_output_TO_IF_ID ;
wire [31 : 0] pc_PLUS4_adder_out ;

wire IF_ID_Write1 ;
wire Flush_Branch1;
wire Flush_Jump1;

// for jump & branch & lw
wire [31 : 0] PC_Counter_Output1 ;
// for control unit
wire [5:0] Op_Code1;

// for ALU control
wire [5:0]  Function_Code1;

// for register file
wire [4:0]  Read_Register_11;
wire [4:0]  Read_Register_21;

// for write back
wire [4:0]  Rd1;

// for hazard detection & forwarding unit
wire [4:0]  RS1;
wire [4:0]  RT1;

// for jump, branch & lw
wire [15:0] Sign_Extend_Imm1;
wire [25:0] Jump_Offset1;

//branch
// sign extend & shift left
wire [31 : 0] sign_extend_out ;
wire [31 : 0] shift_left_branch_out ;
//adder
wire [31 : 0] branch_adder_out;

wire [31 : 0] mux1_out_to_PC;
wire [31 : 0] mux2_out_to_PC;
 
//jump
wire [27 : 0] shift_left_jump_out ;
wire [31 : 0] concatenation_out;



// control unit outputs 

    wire        reg_write1   ;   
    wire        reg_dst1     ;   
    wire        alu_src1     ;   
    wire        branch1      ;   
    wire        mem_write1   ; 
    wire        mem_read1    ;  
    wire        mem_to_reg1  ;   
    wire  [1:0] alu_op1      ;
    wire        jump1        ;

// muxes out
        
    wire        muxes_reg_write_out ;
    wire        muxes_reg_dst_out ;
    wire        muxes_alu_src_out ;
    wire        branch_out ;
    wire        muxes_mem_write_out;
    wire        muxes_mem_read_out;
    wire        muxes_mem_to_reg_out ;
    wire [1:0]  muxes_alu_op_out ;
    wire        jump_out ;

// register file


wire [31 : 0]  out_reg_RD1   ;
wire [31 : 0]  out_reg_RD2  ;
//comparator
wire comparator_out;


//ID/EX OUTS

//control signals
    wire        reg_write_out ;
    wire        reg_dst_out ;
    wire        alu_src_out ;
    wire        ID_EX_mem_write_out;
    wire        ID_EX_mem_read_out;
    wire        ID_EX_mem_to_reg_out ;
    wire [1:0]  alu_op_out ;


// alu control
wire [5 : 0] Function_Code2;
// for load
wire [31 : 0]Sign_Extend_Output1 ;

//ID_EX rgister out
wire [31 : 0]  ID_EX_out_reg_RD1   ;
wire [31 : 0]  ID_EX_out_reg_RD2   ;

//for forwarding unit
wire [4:0]  RS1_f1;
wire [4:0]  RT1_f1;

//for red dst
wire [4:0]  Rt_red_dst;
wire [4:0]  Rd_red_dst;
wire [4:0]  red_dst_mux_out;
//ALU & ITS MUXES
wire [1:0] sel_f1;
wire [1:0] sel_f2;

wire [31 : 0] muxTOALU1;
wire [31 : 0] muxTOMUX;
wire [31 : 0] MUX_ALU_out;
wire [31 : 0] ALU_out;

//alu control

wire  [2:0] ALU_contrl_out;

//ex_mem output
    wire        EX_MEM_reg_write_out ;  //USE IN FU
    wire        EX_MEM_mem_write_out;
    wire        EX_MEM_mem_read_out;
    wire        EX_MEM_mem_to_reg_out ;

//address of memory
wire [31 : 0] EX_MEM_MEM_ADDRESS;

wire [31 : 0] EX_MEM_MEM_DATA;
wire [4:0]  EX_MEM_red_dst_mux_out;

//MEMORY OUT
wire [31 : 0] memory_out;

//mem_wb register

   // -------- Control Signals (Outputs) --------
    wire        MEM_wb__reg_write_out ;  //USE IN FU
    wire        MEM_wb__mem_to_reg_out ;

    // -------- Register Outputs --------
    wire [4:0]   MEM_WB_add_reg1;


    // -------- Data Outputs --------
    wire [31:0]  MEM_WB_Data_Memory_Outpu1;
    wire [31:0]  MEM_WB_ALU_Output_1;

// final oneeeeeeeee
wire [31:0]  input_to_reg;

//hazard detection out
wire Hazard_detectin1;


//pc 
pc_reg PC (
    .pc_next (out_Mux_TO_PC_input),
    .pc_write(pc_write1),
    .clk (clk),
    .pc      (pc_out),
.reset(reset)
);

inst_mem IM (
    .i_addr (pc_out),
    .i_output (i_output_TO_IF_ID)
);

PCAdder PCAdder12(
     .PCAdder1 (pc_out),
     .out_PCAdder1 (pc_PLUS4_adder_out)
); 




IF_ID IF_ID_stage (
    .clk               (clk),
    .IF_ID_Write        (IF_ID_Write1),
    .Flush_Branch       (Flush_Branch1),
    .Flush_Jump         (jump_out),

    .Instruction        (i_output_TO_IF_ID),
    .PC_Counter_Input   (pc_PLUS4_adder_out),

    .PC_Counter_Output  (PC_Counter_Output1),   // output ? ???? ?????
    .Op_Code            (Op_Code1),
    .IF_ID_Function_Code(Function_Code1),
    .Read_Register_1    (Read_Register_11),
    .Read_Register_2    (Read_Register_21),
    .IF_ID_Rd           (Rd1),
    .IF_ID_RS           (RS1),
    .IF_ID_RT           (RT1),
    .Sign_Extend_Imm    (Sign_Extend_Imm1),

    .Jump_Offset        (Jump_Offset1)
);


sign_extend SIGNEXTEND1(
    .instruction_imm (Sign_Extend_Imm1),
    .sign_imm   (sign_extend_out)     
);

shift2 SHIFT(
    .shift2_in(sign_extend_out) ,
    .shift2_out(shift_left_branch_out)    
);

adder1 ADDER(   //Calculate address of branch
    .in_adder1(shift_left_branch_out), //offset after shift
    .in_adder2(PC_Counter_Output1),   //PC+4 >>ins after branch
    .out_adder(branch_adder_out)   //Branch Target Address
);  //Branch Address=(PC+4)+(offset<<2)

mux2_1 MUX21(
    .in1(pc_PLUS4_adder_out),  
   // .in2(pc_PLUS4_adder_out),    
    .in2(branch_adder_out) ,
    .sel(Flush_Branch1),    
    .out(mux1_out_to_PC)   
);

shift1 SHIFT1(
    .shift1_in(Jump_Offset1) ,
    .shift1_out(shift_left_jump_out)  
);

Concatenation_28_32 CONCAT(  //for jump address
   .out(concatenation_out), // Jump_Address[31:0] = {PC[31:28], Jump_Offset[27:0]}
   .a(shift_left_jump_out),  //output for shift left 26 becomes 28
   .b(PC_Counter_Output1)  //highest 4 bit PC+4
);


mux2_1 MUX33(
    .in1(mux1_out_to_PC),    
    .in2(concatenation_out),    
    .sel(jump_out),    
    .out(out_Mux_TO_PC_input)   
);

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

muxes_of_hazard_detection MUXES(
    
    .reg_write (reg_write1)  ,   
    .reg_dst (reg_dst1)    ,   
    .alu_src  (alu_src1)   ,   
    .branch  (branch1)    ,   
    . mem_write  (mem_write1) , 
    . mem_read   (mem_read1) ,   
    . mem_to_reg (mem_to_reg1) ,   
    . alu_op (alu_op1)     ,
    . jump   (jump1)  , 

    // hazard signal
    .hazard_detect_out(Hazard_detectin1),

    // outputs to datapath
    .reg_write_out (muxes_reg_write_out),
    .reg_dst_out   (muxes_reg_dst_out),
    .alu_src_out   (muxes_alu_src_out),
    .branch_out   (branch_out),
    .mem_write_out(muxes_mem_write_out),
    .mem_read_out (muxes_mem_read_out),
    .mem_to_reg_out(muxes_mem_to_reg_out),
    .alu_op_out   (muxes_alu_op_out),
    .jump_out     (jump_out)
);


Register_Module Register_Module1(

.read_data_1(out_reg_RD1),
 .read_data_2(out_reg_RD2),
.clk(clk),
.read_reg_1(Read_Register_11),
.read_reg_2(Read_Register_21),
//
.regwrite(MEM_wb__reg_write_out),

.write_data (input_to_reg),
.write_reg (MEM_WB_add_reg1)
);

branch_comparator branch_comparator1(
    .data1(out_reg_RD1),  //rs value after ID/reg read
    .data2 (out_reg_RD2),  //rt value after ID/reg read
    .equal(comparator_out)  //1 if rs==rt, 0 if different
);

And_gate And_gate1(  //should we make a flush because of branch or not

.And_gate_in1(comparator_out),  //result of comparing , 1 if rt==rs in branch , 0 if not
.And_gate_in2(branch_out),  //1 if it branch , 0 if not branch
.And_gate_out(Flush_Branch1)  // 1 if it branch and there is a flush
);


ID_EX ID_EX_stage (
    .clk                    (clk),

    .Regwrite_Input          (muxes_reg_write_out),
    .MemtoReg_Input          (muxes_mem_to_reg_out),

    // Memory
    .MemRead_Input           (muxes_mem_read_out),
    .MemWrite_Input          (muxes_mem_write_out),

    // Execute
    .RegDst_Input            (muxes_reg_dst_out),
    .ALU_Src_In              (muxes_alu_src_out),

    .ALUOp_Input             (muxes_alu_op_out),

    // -------- Data + Register Info (Inputs) --------
    .Sign_Extend_Input       (sign_extend_out),
    .Read_Data_1_Input       (out_reg_RD1),
    .Read_Data_2_Input       (out_reg_RD2),
    .ID_EX_functionIN        (Function_Code1),

    // For forwarding unit
    .IF_ID_Rs                (RS1),
    .IF_ID_Rt                (RT1),

    // For write-back register selection
    .IF_ID_Rd                (Rd1),

// OUTPUTSSSSS

    // -------- Control Signals (Outputs) --------
    // Write-back
    .Regwrite_Output         (reg_write_out ),
    .MemtoReg_Output         (ID_EX_mem_to_reg_out ),

    // Memory
    .MemRead_Output          (ID_EX_mem_read_out),
    .MemWrite_Output         (ID_EX_mem_write_out),

    // Execute
    .RegDst_Output           (reg_dst_out ),
    .ALU_Src_Out             (alu_src_out),
    .ALUOp_Output            (alu_op_out),


 .ID_EX_functionOUT        (Function_Code2),

    // -------- Data + Register Info (Outputs) --------
    .Sign_Extend_Output      (Sign_Extend_Output1),
    .Read_Data_1_Output      (ID_EX_out_reg_RD1),
    .Read_Data_2_Output      (ID_EX_out_reg_RD2),

    // For forwarding unit
    .ID_EX_Rs_Fowarding      (RS1_f1),
    .ID_EX_Rt_Fowarding      (RT1_f1),

    // For write-back register selection
    .ID_EX_Rt_MUX            (Rt_red_dst),
    .ID_EX_Rd_MUX            (Rd_red_dst)
);






MUX_F1 MUX_F11(
    .MUX_F1_in1(ID_EX_out_reg_RD1),
    .MUX_F1_in2(EX_MEM_MEM_ADDRESS),
    .MUX_F1_in3(input_to_reg),
    .f1_sel(sel_f1),
    .MUX_F1_out1(muxTOALU1)
);

MUX_F2 MUX_F21(
    .MUX_F2_in1(ID_EX_out_reg_RD2),

    .MUX_F2_in2(EX_MEM_MEM_ADDRESS),
    .MUX_F2_in3(input_to_reg),
    .f2_sel(sel_f2),
    .MUX_F2_out1(muxTOMUX)
);

mux2_1_5bits  mux2_11(
    .in1(Rt_red_dst),  
    .in2(Rd_red_dst),     
    .sel(reg_dst_out),    
    .out (red_dst_mux_out)      
);

mux2_1  mux2_1Z(
    .in1(muxTOMUX),  
    .in2(Sign_Extend_Output1),     
    .sel(alu_src_out),    
    .out(MUX_ALU_out)      
);

ALU_control ALU_control1(  //decide which operation will take place
    .ALU_op(alu_op_out),  //main control unit
    .funct(Function_Code2), //ins[5:0] only for rtype
    .ALU_contrl(ALU_contrl_out) //final output to ALU
);


alu alu1(
    .src_a  (MUX_ALU_out)        ,  //rs or forwarding comes from mux
    .src_b  (muxTOALU1)       ,    //rt or immediate value after sign extend
    .alu_control (ALU_contrl_out)   , //add or sub, or ,and ,slt
    .alu_result    (ALU_out)  //output used in calc address for store or load,, Rtype,Beq
         
);

ForwardingUnit ForwardingUnit1(
    .ForwardA (sel_f1),
    .ForwardB (sel_f2),

    .MEM_WB_RegWrite( MEM_wb__reg_write_out),
    .EX_MEM_RegWrite(EX_MEM_reg_write_out),

    .MEM_WB_RegisterRd (MEM_WB_add_reg1),
    .EX_MEM_RegisterRd(EX_MEM_red_dst_mux_out),
    .ID_EX_RegisterRs(RS1_f1),
    .ID_EX_RegisterRt(RT1_f1)
);

//EX_MEM

EX_MEM EX_MEM_stage (   //its function to save results from EX and return them to Mem 
    .clk                        (clk),

    // ------ Control Signals (Inputs) ------
    // Write back signals
    .RegWrite_Input              (reg_write_out),
    .MemtoReg_Input              (ID_EX_mem_to_reg_out),

    // Memory signals
    .MemRead_Input               (ID_EX_mem_read_out),
    .MemWrite_Input              (ID_EX_mem_write_out),

 
    // ------ Register Destination (Input) ------
    .ID_EX_MUX                   (red_dst_mux_out),

    // ------ Data Inputs ------
    .ALU_Result_Input            (ALU_out),  
    .RT_32_Bit_Input             (ID_EX_out_reg_RD2),

//OUTPUTS

    // ------ Control Signals (Outputs) ------
    // Write back signals
    .RegWrite_Output             (EX_MEM_reg_write_out),
    .MemtoReg_Output             (EX_MEM_mem_to_reg_out),

    // Memory signals
    .MemRead_Output              (EX_MEM_mem_read_out),
    .MemWrite_Output             (EX_MEM_mem_write_out),

    // ------ Forwarding + WB Outputs ------
    .EX_MEM_RD                     (EX_MEM_red_dst_mux_out), 

    // ------ Data Outputs ------
    .ALU_Result_Output            (EX_MEM_MEM_ADDRESS),
    .RT_32_Bit_Output             (EX_MEM_MEM_DATA)
);



data_memory data_memory1 (  //for lw and sw
   .address (EX_MEM_MEM_ADDRESS),  //address to read or writ in ,result from ALU
    .write_data(EX_MEM_MEM_DATA) , //DATA used in sw
    .clk (clk),
    .mem_write(EX_MEM_mem_write_out), //=1 write in mem,=0 no write
    .mem_read(EX_MEM_mem_read_out),  //=1 read from mem,=0 no read
    .read_data (memory_out)  //data read from memory and will be wrote in reg file in WB
);


//mem wb

MEM_WB_Pipeline_Module MEM_WB_stage (
    .clk                            (clk),

    // -------- Control Signals (Inputs) --------
    .Regwrite_Input                 (EX_MEM_reg_write_out),
    .MemtoReg_Input                 (EX_MEM_mem_to_reg_out),

 // -------- Register Destination --------
    .EX_MEM_RD                      (EX_MEM_red_dst_mux_out), 

    // -------- Data Inputs --------
    .Data_Memory_Output_IN           (memory_out),
    .ALU_Output_IN                  (EX_MEM_MEM_ADDRESS),

// OUTPUTS

    // -------- Control Signals (Outputs) --------
    .Regwrite_Output                (MEM_wb__reg_write_out ),
    .MemtoReg_Output                (MEM_wb__mem_to_reg_out),

    // -------- Register Outputs --------
    .MEM_WB_reg                     (MEM_WB_add_reg1),

    // -------- Data Outputs --------
    .Data_Memory_Output_to_MUX       (MEM_WB_Data_Memory_Outpu1),
    .ALU_Output_to_MUX               (MEM_WB_ALU_Output_1)
);


mux2_1 mux2_1finalll(
   // .in1 (MEM_WB_Data_Memory_Outpu1),  
    .in1 (MEM_WB_ALU_Output_1),
    .in2(MEM_WB_Data_Memory_Outpu1),     
    .sel(MEM_wb__mem_to_reg_out),    
    .out  (input_to_reg)   
);


Hazard_detection_unit Hazard_detection_unit11(
    .ID_EX_RegisterRt (Rt_red_dst), //Reg where lw writes in ,comes from ID/EX
    .IF_ID_RegisterRs (RS1) ,
    .IF_ID_RegisterRt (RT1) ,
    .ID_EX_Mem_Read(ID_EX_mem_read_out) , //=1 it is lw,=0 no load
    .IF_ID_Enable(IF_ID_Write1) ,
    .PC_Write_Enable(pc_write1),
    .Mux_Output (Hazard_detectin1) 
);

endmodule