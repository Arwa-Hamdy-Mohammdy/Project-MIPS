module Concatenation_28_32(out, a , b);
output reg [31:0] out;
input [27:0] a;
input [31:0] b;

always@(*) 
begin
        out[31: 28] =  b [31: 28];
	out [27:0]   = a ;
end
endmodule

/*
Concatenation_28_32 CONCAT(  //for jump address
   .out(concatenation_out), // Jump_Address[31:0] = {PC[31:28], Jump_Offset[27:0]}
   .a(shift_left_jump_out),  //output for shift left 26 becomes 28
   .b(PC_Counter_Output1)  //highest 4 bit PC+4
);
*/