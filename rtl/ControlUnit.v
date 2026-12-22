/*
Control Unit
Funtionality: Reeives the 4-bit opcode from the
instruction decoder and genereates control signals
Input: 4-bit opcode
Output: ALU_S: [3:0] Selects the ALU Operation
		  WE: 1-bit Enables register writing
		  WriteDataSel: 1-bit Selects between imm or ALU result
		  PC_EN: 1-bit Enables PC Increment
*/
module ControlUnit(Opcode, ALU_S, WE, WriteDataSel, PC_EN);
//Declaring Inputs
input [3:0] Opcode;

//Declaring outputs
output reg [2:0] ALU_S;
output reg WE, WriteDataSel, PC_EN;

// Combinational control logic
    always @(*)
    begin
        case (Opcode)

            // ADD
            4'b0000:
            begin
                ALU_S = 3'b000;
                WE = 1'b1;
                WriteDataSel = 1'b1;
                PC_EN = 1'b1;
            end

            // SUB
            4'b0001:
            begin
                ALU_S = 3'b010;
                WE = 1'b1;
                WriteDataSel = 1'b1;
                PC_EN = 1'b1;
            end

            // LOAD
            4'b0010:
            begin
                ALU_S = 3'b000;
                WE = 1'b1;
                WriteDataSel = 1'b0;
                PC_EN = 1'b1;
            end

            // AND
            4'b0011:
            begin
                ALU_S = 3'b100;
                WE = 1'b1;
                WriteDataSel = 1'b1;
                PC_EN = 1'b1;
            end

            // OR
            4'b0100:
            begin
                ALU_S = 3'b101;
                WE = 1'b1;
                WriteDataSel = 1'b1;
                PC_EN = 1'b1;
            end

            // Default Instr:
            default:
            begin
                ALU_S = 3'b000;
                WE = 1'b0;
                WriteDataSel = 1'b0;
                PC_EN = 1'b0;
            end

        endcase
    end

endmodule
