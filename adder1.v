module adder1(  //
input [31:0] in_adder1,
input [31:0] in_adder2,
output [31:0] out_adder
);
assign out_adder = in_adder1 + in_adder2;

endmodule


/*adder1 ADDER(   //Calculate address of branch
    .in_adder1(shift_left_branch_out), //offset after shift
    .in_adder2(PC_Counter_Output1),   //PC+4 >>ins after branch
    .out_adder(branch_adder_out)   //Branch Target Address
);  //Branch Address=(PC+4)+(offset<<2)

*/