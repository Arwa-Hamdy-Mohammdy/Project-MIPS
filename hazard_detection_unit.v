module Hazard_detection_unit (
input [4:0] ID_EX_RegisterRt ,
input [4:0] IF_ID_RegisterRs ,
input [4:0] IF_ID_RegisterRt ,
input ID_EX_Mem_Read ,  //=1 if it lw
//outputs for STALL
output reg IF_ID_Enable ,  //allow or prevent IF/ID
output reg PC_Write_Enable , // allow or prevent updating PC
output reg Mux_Output //enter NOP instead of control signals
);

initial 

begin 
	IF_ID_Enable = 1;
	PC_Write_Enable =1;

end


always@(*)
begin //condition for hazard : ins=load; Rt is used in the next ins as Rt or Rs
	if( ( (ID_EX_Mem_Read==1) & ((ID_EX_RegisterRt == IF_ID_RegisterRt) | (ID_EX_RegisterRt == IF_ID_RegisterRs) ) ) )
		begin
			Mux_Output = 0; // insert NOP
			IF_ID_Enable= 0; //no fetch for next ins
			PC_Write_Enable = 0; //stop PC
			
		end
	else
		begin
			Mux_Output = 1;
			IF_ID_Enable = 1; 
			PC_Write_Enable = 1; 
		
		end

end

endmodule