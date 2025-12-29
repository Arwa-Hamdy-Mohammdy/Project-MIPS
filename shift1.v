module shift1(  //for Jump address
    input  [25:0] shift1_in ,
    output [27:0] shift1_out        
);
    assign shift1_out = shift1_in << 2 ;
endmodule
// after 2 shits it becomes 28 
// we will add highest 4 bits from PC it will be 32 bit