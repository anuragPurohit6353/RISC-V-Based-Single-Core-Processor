module register_file(clk,rst,A1,A2,A3,WD3,WE3,RD1,RD2);

input clk,rst,WE3;
input [4:0] A1,A2,A3;
input [31:0] WD3;

output [31:0] RD1,RD2;

//register creation : 
reg [31:0] register [31:0];

//read functionality : 
assign RD1 = (rst == 1'b0) ? 32'h00000000 : register[A1];
assign RD2 = (rst == 1'b0) ? 32'h00000000 : register[A2];


always@(posedge clk) begin
    if(WE3) begin
        register[A3] <= WD3;
    end
end


initial begin
    register[5] = 32'h00000005 ;
    register[6] = 32'h00000004 ;
    // register[11] = 32'h00000028 ;
    // register[12] = 32'h00000028 ;
end

endmodule