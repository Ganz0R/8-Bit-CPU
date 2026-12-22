/*
Datapath
Connects the RegisterFile and ALU.

The RegisterFile provides two operands to the ALU.
A multiplexer selects either immediate data or the
ALU result to be written back into the RegisterFile.
*/

module Datapath(
    clk, reset, WE,
    ReadAddr1, ReadAddr2, WriteAddr,
    ALU_S, ImmediateData, WriteDataSel,
    ReadData1, ReadData2, ALU_Result, Cout
);

    input clk, reset, WE;
    input [1:0] ReadAddr1, ReadAddr2, WriteAddr;
    input [2:0] ALU_S;
    input [7:0] ImmediateData;
    input WriteDataSel;

    output [7:0] ReadData1, ReadData2;
    output [7:0] ALU_Result;
    output Cout;

    wire [7:0] WriteData;

    // Select the source of the data to be written.
    // 0: ImmediateData
    // 1: ALU_Result
    assign WriteData = (WriteDataSel == 1'b0)
                       ? ImmediateData : ALU_Result;

    // RegisterFile
    RegisterFile register_file(
        .clk(clk),
        .reset(reset),
        .WE(WE),
        .ReadAddr1(ReadAddr1),
        .ReadAddr2(ReadAddr2),
        .WriteAddr(WriteAddr),
        .WriteData(WriteData),
        .ReadData1(ReadData1),
        .ReadData2(ReadData2)
    );

    // Arithmetic Logic Unit
    ALU alu(
        .A(ReadData1),
        .B(ReadData2),
        .S(ALU_S),
        .F(ALU_Result),
        .Cout(Cout)
    );

endmodule
