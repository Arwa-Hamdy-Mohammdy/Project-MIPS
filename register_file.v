module Register_Module(read_data_1, read_data_2, read_reg_1, read_reg_2, write_reg, write_data, regwrite, clk);

output reg [31:0] read_data_1, read_data_2;

//
input regwrite;

input [31:0] write_data;
input[4:0] read_reg_1, read_reg_2, write_reg;

input clk;

reg [31:0] regfile[0:31]; 


initial 

begin 
	regfile[32'd1] = 32'd1;
	regfile[32'd2] = 32'd2;
	regfile[32'd3] = 32'd0;
	regfile[32'd4] = 32'd8;
	regfile[32'd5] = 32'd5;
	regfile[32'd6] = 32'd0;

end 

always@(posedge  clk)
begin 
// add  &~(write_reg == 32'd0)
if (regwrite == 1  &~(write_reg == 5'd0))
	begin

		 regfile[write_reg] = write_data;
	end 
end

always@(read_reg_1, read_reg_2)
begin

	 read_data_1 = regfile[read_reg_1];
	 read_data_2 = regfile[read_reg_2];
end
endmodule
