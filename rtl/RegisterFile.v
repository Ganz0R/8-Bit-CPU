/*
Expected Functionality of RegisterFile:
We have four general-purpose registers, from R0 to R3.

1) Read two registers at the same time.
2) Receive a value to store (such as a result from the ALU).
3) Write that value into a destination register.

Notes:
- Registers must remember their values, so sequential
  logic is required to store data.
- Reading is performed using combinational logic.
*/

module RegisterFile(clk, reset, WE, ReadAddr1, ReadAddr2,
                    WriteAddr, WriteData, ReadData1, ReadData2);

    /*
    Declaring Inputs and Outputs

    clk: Clock signal
    reset: Resets all registers to zero
    WE: Write Enable
    ReadAddr1: Address of first register to read
    ReadAddr2: Address of second register to read
    WriteAddr: Address of register to write
    WriteData: 8-bit value to store
    ReadData1: First 8-bit operand
    ReadData2: Second 8-bit operand
    */

    input clk, reset, WE;
    input [1:0] ReadAddr1, ReadAddr2;
    input [1:0] WriteAddr;
    input [7:0] WriteData;

    output [7:0] ReadData1, ReadData2;

    // Register array: four registers, each 8 bits wide
    reg [7:0] registers [0:3];

    // Integer used to iterate through the registers
    integer i;

    /*
    Sequential logic for writing into the register file.

    If reset == 1, all four registers are cleared
    on the next rising clock edge.

    Otherwise, if WE == 1, WriteData is stored
    in the register selected by WriteAddr.
    */

    always @(posedge clk)
    begin
        if (reset)
        begin
            for (i = 0; i < 4; i = i + 1)
                registers[i] <= 8'd0;
        end

        else if (WE)
        begin
            registers[WriteAddr] <= WriteData;
        end
    end

    /*
    Combinational read logic.

    The values of the selected registers are
    continuously passed to ReadData1 and ReadData2.
    */

    assign ReadData1 = registers[ReadAddr1];
    assign ReadData2 = registers[ReadAddr2];

endmodule

	