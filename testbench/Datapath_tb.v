`timescale 1ns/1ps

module Datapath_tb;

    // Input signals
    reg clk, reset, WE;
    reg [1:0] ReadAddr1, ReadAddr2, WriteAddr;
    reg [2:0] ALU_S;
    reg [7:0] ImmediateData;
    reg WriteDataSel;

    // Output signals
    wire [7:0] ReadData1, ReadData2;
    wire [7:0] ALU_Result;
    wire Cout;

    // Device Under Test
    Datapath DUT(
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

    // Clock generation
    initial clk = 0;
    always #50 clk = ~clk;

    // Test sequence
    initial begin

        // Initialize all inputs
        reset = 1;
        WE = 0;
        ReadAddr1 = 0;
        ReadAddr2 = 0;
        WriteAddr = 0;
        ALU_S = 0;
        ImmediateData = 0;
        WriteDataSel = 0;

        #100;

        // Load 5 into R0
        reset = 0;
        WE = 1;
        WriteDataSel = 0;
        WriteAddr = 2'b00;
        ImmediateData = 8'd5;

        #100;

        // Load 10 into R1
        WriteAddr = 2'b01;
        ImmediateData = 8'd10;

        #100;

        // ADD R2, R0, R1
        ReadAddr1 = 2'b00;
        ReadAddr2 = 2'b01;
        WriteAddr = 2'b10;
        ALU_S = 3'b000;
        WriteDataSel = 1;

        #100;

        // SUB R3, R1, R0
        ReadAddr1 = 2'b01;
        ReadAddr2 = 2'b00;
        WriteAddr = 2'b11;
        ALU_S = 3'b010;

        #100;

        // Read R2 and R3
        WE = 0;
        ReadAddr1 = 2'b10;
        ReadAddr2 = 2'b11;
        ALU_S = 3'b000;

        #100;

        // Verify the results
        if (ReadData1 == 8'd15 &&
            ReadData2 == 8'd5)
            $display("TEST PASSED");
        else
            $display("TEST FAILED");

        $stop;

    end

endmodule