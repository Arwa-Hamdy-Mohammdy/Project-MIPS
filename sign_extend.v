module sign_extend (  //convert 16 bit to 32
    input  [15:0] instruction_imm , //from IF/ID
    output [31:0] sign_imm  //After extention      
);
    assign sign_imm = {{16{instruction_imm[15]}},instruction_imm} ;
endmodule

//bit 15 is the msb so it decides if it pos or neg value
////repeat it 16 times to fill 32 
// if it negative we wwil repeat 1
// if it positive we wwil repeat 0