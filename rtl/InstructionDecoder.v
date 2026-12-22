/*
Instruction Decoder

Extracts the fields like OPcode, WriteAdd, and so on
from a 16-bit machine instruction.
*/

module InstructionDecoder(
    Instruction, Opcode, WriteAddr,
    ReadAddr1, ReadAddr2, ImmediateData
);

    // Declaring input
    input [15:0] Instruction;

    // Declaring outputs
    output [3:0] Opcode;
    output [1:0] WriteAddr; //Dest.Add
    output [1:0] ReadAddr1; //OP1
    output [1:0] ReadAddr2; //OP2
    output [7:0] ImmediateData; //Imm8 

    // Extracting instruction fields
    assign Opcode        = Instruction[15:12];
    assign WriteAddr     = Instruction[11:10];
    assign ReadAddr1     = Instruction[9:8];
    assign ReadAddr2     = Instruction[7:6];
    assign ImmediateData = Instruction[7:0];

endmodule
