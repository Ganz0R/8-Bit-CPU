
`timescale 1ns/1ps

module CPU_tb;

    reg clk, reset, Step_EN;

    wire [7:0] PC;
    wire [15:0] Instruction;
    wire [3:0] Opcode;

    wire [7:0] ReadData1, ReadData2;
    wire [7:0] ALU_Result;
    wire [7:0] WriteData;
    wire Cout;

    wire WE, PC_EN;
    wire [2:0] ALU_S;
    wire WriteDataSel;

    CPU uut(
        .clk(clk),
        .reset(reset),
        .Step_EN(Step_EN),
        .PC(PC),
        .Instruction(Instruction),
        .Opcode(Opcode),
        .ReadData1(ReadData1),
        .ReadData2(ReadData2),
        .ALU_Result(ALU_Result),
        .Cout(Cout),
        .WE(WE),
        .PC_EN(PC_EN),
        .ALU_S(ALU_S),
        .WriteDataSel(WriteDataSel),
        .WriteData(WriteData)
    );

    // Generate clock
    initial clk = 0;
    always #50 clk = ~clk;

    initial
    begin
        // Reset CPU
        reset = 1;
        Step_EN = 0;
        #100;

        reset = 0;

        // Keep CPU paused
        #200;

        // Execute six instructions
        repeat (6)
        begin
            Step_EN = 1;
            #100;

            Step_EN = 0;
            #200;
        end

        // Attempt execution at unsupported opcode
        Step_EN = 1;
        #100;

        Step_EN = 0;
        #200;

        $stop;
    end

endmodule

