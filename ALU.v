module ALU(A,B,ALUControl,ALU_OUT,N,Z,C,V);

//inputs Signals
input [31:0] A,B;
input [2:0]ALUControl;

//output Signal
output [31:0]ALU_OUT;
output N,Z,C,V;


wire [31:0] A_and_B;
wire [31:0] A_or_B;
wire [31:0] not_b;
wire [31:0] mux1;
wire [31:0] sum;
wire [31:0] mux2;
wire Cout;
wire [31:0] slt;

assign A_and_B = A & B;
assign A_or_B = A | B ;

// now Add & Sub ;

assign not_b = ~B;

assign mux1 = (ALUControl[0] == 0) ? B : not_b;
                                                // add 1 extra bit so that hold a our carry flag
assign {Cout,sum} = A + mux1 + ALUControl[0] ; //it is help to subtraction process with 2's complement 

assign slt = {31'b0000000000000000000000000000000,sum[31]};
// ALU Part : 

assign mux2 = (ALUControl[2:0] == 3'b000) ? sum :
              (ALUControl[2:0] == 3'b001) ? sum : 
              (ALUControl[2:0] == 3'b010) ? A_and_B :
              (ALUControl[2:0] == 3'b011) ? A_or_B : 
              (ALUControl[2:0] == 3'b101) ? slt : 32'h00000000;



assign ALU_OUT = mux2;

//Zero Flag

assign Z = &(~ALU_OUT);       //here i use a reduction operator to check Zero FLag;

//negative flag 

assign N = ALU_OUT[31];     //check the MSB

// carry flag

assign C = Cout & (~ALUControl[1]);

//overflow flag 

assign V = (~ALUControl[1] & (A[31] ^ sum[31]))   & (~(A[31] ^ B[31] ^ ALUControl[0]));

 
endmodule