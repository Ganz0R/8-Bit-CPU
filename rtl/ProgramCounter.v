/*
Program Counter File
Note: We are making an 8-bit CPU, hence we can address 2^8 Addr.
Functionality: Store the address of the current instr.
The Program Counter should increment at every rising edge
if PC_EN == 1

*/
module ProgramCounter(clk, reset, PC_EN, PC);

//Declaring Inputs
input clk, reset, PC_EN;

//Declaring output reg
output reg [7:0] PC; 

//Synchronous Seq. Log
always @(posedge clk)
	begin
		if (reset)
		//reset PC
			PC <= 8'd0;
		//Else increment by 1
		else if (PC_EN)
			PC <= PC + 8'd1;
	end
endmodule