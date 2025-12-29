module shift2(  //for branch
    input  [31:0] shift2_in ,
    output [31:0] shift2_out        
);
    assign shift2_out = shift2_in << 2 ;
endmodule
//offset at first= 16 bit
//sign extend 
//shift left 2=*4