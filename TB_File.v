module TB_File();

reg clk;
reg reset;

Top_Level_Module Top_Level( 
    .clk(clk),
    .reset(reset)
);

initial begin
    clk   = 0;
    reset = 1;        // reset asserted at start
    #200;             // hold reset for some time
    reset = 0;        // deassert reset
end 

always #100 clk = ~clk;

endmodule
