module instruction_mem(Addr,rst,RD);

input [31:0]Addr;
input rst;

output [31:0]RD;

reg [31:0] mem[1023:0];

assign RD = (~rst) ? {32{1'b0}} : mem[Addr[31:2]];


initial begin
    $readmemh("memfile.hex",mem);
end
initial begin
    mem[0] = 32'hFFC4A303;
    mem[1] = 32'h00832383;
    mem[2] = 32'h0064A423;
    mem[3] = 32'h00B62423;
    mem[0] = 32'h0062E233;
end

endmodule