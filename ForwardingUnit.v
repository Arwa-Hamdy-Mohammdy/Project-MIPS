module ForwardingUnit(  //00>reg file,10>EX/MEM,01>MEM/WB
    output reg [1:0] ForwardA, //input from alu
    output reg [1:0] ForwardB,  //input from alu

    input MEM_WB_RegWrite,    //REGwrite=0 > no forwarding
    input EX_MEM_RegWrite,

    input [4:0] MEM_WB_RegisterRd,
    input [4:0] EX_MEM_RegisterRd,
    input [4:0] ID_EX_RegisterRs,
    input [4:0] ID_EX_RegisterRt
);

always @(*) begin



    // EX/MEM forwarding  //Rd==Rs or Rd==Rt
    if (EX_MEM_RegWrite && (EX_MEM_RegisterRd != 0) &&
        (EX_MEM_RegisterRd == ID_EX_RegisterRs))
        ForwardA = 2'b10;

    else if (EX_MEM_RegWrite && (EX_MEM_RegisterRd != 0) &&
             (EX_MEM_RegisterRd == ID_EX_RegisterRt))
        ForwardB = 2'b10;

    // MEM/WB forwarding
    else if (MEM_WB_RegWrite && (MEM_WB_RegisterRd != 0) &&
             (MEM_WB_RegisterRd == ID_EX_RegisterRs))
        ForwardA = 2'b01;

    else if (MEM_WB_RegWrite && (MEM_WB_RegisterRd != 0) &&
             (MEM_WB_RegisterRd == ID_EX_RegisterRt))
        ForwardB = 2'b01;
    else

    ForwardA = 2'b00;  //default
    ForwardB = 2'b00;
end

endmodule