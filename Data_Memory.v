module Data_memory(A,WD,clk,rst,WE,RD);

input clk,WE,rst;
input [31:0]A,WD;

output [31:0] RD;

reg [31:0] mem [1023:0];
//read
assign RD = (~rst) ? 32'h00000000 : mem[A];

//write
always@(posedge clk) begin
if(WE) begin
    mem[A] <= WD;
end
end

initial begin
    mem[28] = 32'h00000020 ;
    mem[40] = 32'h00000002 ;
end

endmodule