/*
8-Bit Single-Cycle CPU

Integrates the Program Counter, Instruction ROM,
Instruction Decoder, Control Unit, and Datapath.
*/

module CPU(
    clk, reset, Step_EN,
    PC, Instruction, Opcode,
    ReadData1, ReadData2, ALU_Result, Cout,
    WE, PC_EN, ALU_S, WriteDataSel,
    WriteData
);

    // Declaring inputs
    input clk, reset, Step_EN;

    // Declaring outputs
    output [7:0] PC;
    output [15:0] Instruction;
    output [3:0] Opcode;

    output [7:0] ReadData1, ReadData2;
    output [7:0] ALU_Result;
    output Cout;

    output WE, PC_EN;
    output [2:0] ALU_S;
    output WriteDataSel;
    output [7:0] WriteData;

    // Declaring internal wires
    wire [1:0] ReadAddr1, ReadAddr2;
    wire [1:0] WriteAddr;
    wire [7:0] ImmediateData;

    wire Control_WE;
    wire Control_PC_EN;

    // Execution enable logic
    assign WE = Control_WE & Step_EN;
    assign PC_EN = Control_PC_EN & Step_EN;

    // Expose writeback data
    assign WriteData = (WriteDataSel == 1'b0)
                       ? ImmediateData : ALU_Result;

    // Program Counter
    ProgramCounter program_counter(
        .clk(clk),
        .reset(reset),
        .PC_EN(PC_EN),
        .PC(PC)
    );

    // Instruction ROM
    InstructionROM instruction_rom(
        .Address(PC),
        .Instruction(Instruction)
    );

    // Instruction Decoder
    InstructionDecoder instruction_decoder(
        .Instruction(Instruction),
        .Opcode(Opcode),
        .WriteAddr(WriteAddr),
        .ReadAddr1(ReadAddr1),
        .ReadAddr2(ReadAddr2),
        .ImmediateData(ImmediateData)
    );

    // Control Unit
    ControlUnit control_unit(
        .Opcode(Opcode),
        .ALU_S(ALU_S),
        .WE(Control_WE),
        .WriteDataSel(WriteDataSel),
        .PC_EN(Control_PC_EN)
    );

    // Datapath
    Datapath datapath(
        .clk(clk),
        .reset(reset),
        .WE(WE),
        .ReadAddr1(ReadAddr1),
        .ReadAddr2(ReadAddr2),
        .WriteAddr(WriteAddr),
        .ALU_S(ALU_S),
        .ImmediateData(ImmediateData),
        .WriteDataSel(WriteDataSel),
        .ReadData1(ReadData1),
        .ReadData2(ReadData2),
        .ALU_Result(ALU_Result),
        .Cout(Cout)
    );

endmodule