module And_gate(

input And_gate_in1,
input And_gate_in2,
output And_gate_out
);
assign And_gate_out = And_gate_in1 & And_gate_in2;

endmodule
/*
And_gate And_gate1(  //should we make a flush because of branch or not

.And_gate_in1(comparator_out),  //result of comparing , 1 if rt==rs in branch , 0 if not
.And_gate_in2(branch_out),  //1 if it branch , 0 if not branch
.And_gate_out(Flush_Branch1)  // 1 if it branch and there is a flush
);
*/