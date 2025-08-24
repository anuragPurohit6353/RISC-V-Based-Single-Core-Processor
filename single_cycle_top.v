`include "PC.v"
`include "instruction_memory.v"
`include "register_file.v"
`include "Sign_Extend.v"
`include "ALU.v"
`include "Control_Unit_Top.v"
`include "Data_memory.v"
`include "PC_adder.v"
`include "mux.v"

module single_cycle_top (clk,rst);

input clk,rst;

// now instaneous all smaal part : 

wire [31:0] PC_TOP,RD_instr,RD1_Top,RD2_Top,Imm_Ext_Top,ALU_Result,ReadData,PCplus4,RD,SrcB,Result;  // it will  connnect PC to the address of Instruction Memory
wire RegWrite,MemWrite,ALUSrc,ResultSrc; 
wire [2:0] ALUControl_Top;
wire [1:0]ImmSrc;

P_C P_C (
    .clk(clk),
    .rst(rst),
    .PC(PC_TOP),
    .PC_NEXT(PCplus4)
);

PC_adder PC_adder(.a(PC_TOP),
                  .b(32'd4),
                  .c(PCplus4)
                  );

instruction_mem instruction_mem ( .rst(rst),
                                    .Addr(PC_TOP),
                                    .RD(RD_instr));


register_file register_file (.clk(clk),
                            .rst(rst),
                            .A1(RD_instr[19:15]),
                            .A2(RD_instr[24:20]),
                            .A3(RD_instr[11:7]),
                            .WD3(Result),
                            .WE3(RegWrite),
                            .RD1(RD1_Top),
                            .RD2(RD2_Top));

Sign_Extend Sign_Extend ( .In(RD_instr),
                          .ImmSrc(ImmSrc[0]),
                          .Imm_Ext(Imm_Ext_Top)
                        );


mux mux_register_to_alu(.a(RD1_Top),
                        .b(Imm_Ext_Top),
                        .s(ALUSrc),
                        .c(SrcB)

);
ALU ALU(.A(RD1_Top),
        .B(SrcB),
        .ALUControl(ALUControl_Top),
        .ALU_OUT(ALU_Result),
        .N(),
        .Z(),
        .C(),
        .V()
    );


Control_Unit_Top Control_Unit_Top(.Op(RD_instr[6:0]),
                                 .RegWrite(RegWrite),
                                 .ImmSrc(ImmSrc),
                                 .ALUSrc(ALUSrc),
                                 .MemWrite(MemWrite),
                                 .ResultSrc(ResultSrc),
                                 .Branch(),
                                 .funct3(RD_instr[14:12]),
                                 .funct7(),
                                 .ALUControl(ALUControl_Top)
                                );


Data_memory Data_memory(.A(ALU_Result),
                        .clk(clk),
                        .WD(),
                        .rst(rst),
                        .WE(MemWrite),
                        .RD(ReadData)
);



mux mux_dataMemory_to_registerFIle(.a(ALU_Result),
                                    .b(ReadData),
                                    .s(ResultSrc),
                                    .c(Result)

);

endmodule