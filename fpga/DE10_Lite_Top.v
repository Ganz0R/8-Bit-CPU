module DE10_Lite_Top(
    MAX10_CLK1_50,
    KEY,
    LEDR,
    HEX0, HEX1, HEX2,
    HEX3, HEX4, HEX5
);

    // Declaring physical inputs
    input MAX10_CLK1_50;
    input [1:0] KEY;

    // Declaring physical outputs
    output [9:0] LEDR;

    output [6:0] HEX0, HEX1, HEX2;
    output [6:0] HEX3, HEX4, HEX5;

    // Internal control signals
    wire clk;
    wire reset;
    wire Step_EN;

    // CPU output signals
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

    // Last written value
    wire [7:0] LastWrite;

    // System clock
    assign clk = MAX10_CLK1_50;

    // Button Controller
    ButtonController button_controller(
        .clk(clk),
        .KEY(KEY[0]),
        .Pulse(Step_EN)
    );

    // Reset Synchronizer
    ResetSynchronizer reset_synchronizer(
        .clk(clk),
        .KEY(KEY[1]),
        .reset(reset)
    );

    // 8-bit CPU
    CPU cpu(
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

    // Last Write Register
    LastWriteRegister last_write_register(
        .clk(clk),
        .reset(reset),
        .WE(WE),
        .WriteData(WriteData),
        .LastWrite(LastWrite)
    );

    // LED assignments
    assign LEDR[7:0] = LastWrite;
    assign LEDR[8] = Cout;
    assign LEDR[9] = (Opcode > 4'd4);

    // Display LastWrite
    SevenSegmentDecoder display0(
        .Data(LastWrite[3:0]),
        .HEX(HEX0)
    );

    SevenSegmentDecoder display1(
        .Data(LastWrite[7:4]),
        .HEX(HEX1)
    );

    // Display Program Counter
    SevenSegmentDecoder display2(
        .Data(PC[3:0]),
        .HEX(HEX2)
    );

    SevenSegmentDecoder display3(
        .Data(PC[7:4]),
        .HEX(HEX3)
    );

    // Display current opcode
    SevenSegmentDecoder display4(
        .Data(Opcode),
        .HEX(HEX4)
    );

    // Turn off unused display
    assign HEX5 = 7'b1111111;

endmodule
