/*
Instruction ROM: Where we store our program
We follow a conventional 16-bit instruction
Input: 8-bit Address
Output: 16-bit machine instruction
FORMAT: 	OPCODE 15-12 BITS
			DR 11-10
			SR1 9-8
			SR2 7-6
			Reserved 5-0
*/
module InstructionROM(Address, Instruction);

    input [7:0] Address;
    output reg [15:0] Instruction;

    // Combinational logic
    always @(*)
    begin
        case (Address)

            // LOAD R0, 5
            8'd0: Instruction = 16'h2005;

            // LOAD R1, 10
            8'd1: Instruction = 16'h240A;

            // ADD R2, R0, R1
            8'd2: Instruction = 16'h0840;

            // SUB R3, R1, R0
            8'd3: Instruction = 16'h1D00;

            // AND R2, R0, R1
            8'd4: Instruction = 16'h3840;

            // OR R3, R0, R1
            8'd5: Instruction = 16'h4C40;

            // Unused instruction addresses
            default: Instruction = 16'hFFFF;

        endcase
    end

endmodule