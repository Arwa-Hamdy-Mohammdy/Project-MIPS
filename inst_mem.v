module inst_mem (
    input [31:0] i_addr,  // Address of the instruction
    //input clk;
    output reg[31:0] i_output  // The instruction output
);

reg [7:0] i_mem [0:399];  
initial begin 
{i_mem[3],i_mem[2],i_mem[1],i_mem[0]}  = 32'B00000000001000100001100000100000; 
{i_mem[7],i_mem[6],i_mem[5],i_mem[4]}  = 32'B00000000100001010011000000100010; 

end
always@(*)

begin
	//big endian
	i_output = {i_mem[i_addr+3], i_mem[i_addr+2], i_mem[i_addr+1] , i_mem[i_addr]};
	
end


endmodule