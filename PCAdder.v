module PCAdder(
input [31:0] PCAdder1,

output [31:0] out_PCAdder1
);
assign out_PCAdder1 = PCAdder1 + 4;

endmodule