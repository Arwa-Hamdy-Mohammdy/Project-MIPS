module data_memory (
    input      [31:0] address, //address in memory
    input      [31:0] write_data, //where to write in memory
    input              clk,
    input              mem_write,  //write signal SW
    input              mem_read,   //read signal  LW
    output reg [31:0]  read_data   //where to read
);
 


    integer i;
    reg [31:0] mem [0:99];  //size=100,each place=32

initial 

begin 

//LW $1, 0($0)
mem [32'd0] = 32'd10;

//SW $8, 0($0)
//memfile [32'd0] = 32'd0;
end

    // Read operation (combinational)
    always @(*) begin
        if (mem_read && address < 100)  //read from memory if signal read=1 and adress <100
            read_data = mem[address];
        else
            read_data = 32'b0;   //else still in the dirst location
    end

    // Write operation (sequential)
    always @(posedge clk ) begin
       
       if (mem_write && address < 100) begin
            mem[address] <= write_data; //write data at this address
        end
    end

endmodule

/*
data_memory data_memory1 (  //for lw and sw
   .address (EX_MEM_MEM_ADDRESS),  //address to read or writ in ,result from ALU
    .write_data(EX_MEM_MEM_DATA) , //DATA used in sw
    .clk (clk),
    .mem_write(EX_MEM_mem_write_out), //=1 write in mem,=0 no write
    .mem_read(EX_MEM_mem_read_out),  //=1 read from mem,=0 no read
    .read_data (memory_out)  //data read from memory and will be wrote in reg file in WB
);
*/