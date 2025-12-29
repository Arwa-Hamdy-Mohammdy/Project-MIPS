module mux_Write_Addr(
    input  [4:0] in1_Write_Addr,  
    input  [4:0] in2_Write_Addr,     
    input        sel2,    
    output [4:0] out_Write_Addr      
);

    assign out_Write_Addr = (sel2) ? in2_Write_Addr : in1_Write_Addr;   

endmodule

