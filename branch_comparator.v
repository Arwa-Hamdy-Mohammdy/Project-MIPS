module branch_comparator (  //for branch
    input  [31:0] data1,
    input  [31:0] data2,
    output        equal
);

assign equal = (data1 == data2);   //beq rs,rt,label

endmodule
/*
branch_comparator branch_comparator1(
    .data1(out_reg_RD1),  //rs value after ID/reg read
    .data2 (out_reg_RD2),  //rt value after ID/reg read
    .equal(comparator_out)  //1 if rs==rt, 0 if different
);
*/