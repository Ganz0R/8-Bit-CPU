module MathUnit(A, B, S, F, Cout);
	/*
	Declaring Inputs and Outputs
	A: First 8-bit Operand
	B: Second 8-bit operand
	S: Selector Control
	F: 8-bit Result
	Cout: Carry bit
	*/
	input [7:0] A, B;
	input [1:0] S;
	output [7:0] F;
	output Cout;
	
	//9-bit result to save carry
	wire [8:0] result;
	
	/*
    Selecting the operation based on the value of S
    00: Addition of A and B
    01: Increment A by 1
    10: Subtraction of B from A
    11: Decrement A by 1
    Using 1'b0 to extend the operands to 9 bits for the carry
    Using 9'd1 to represent the value 1 in 9 bits
	*/
	assign result = (S == 2'b00) ? {1'b0, A} + {1'b0, B} :
						 (S == 2'b01) ? {1'b0, A} + 9'd1 :
						 (S == 2'b10) ? {1'b0, A} + {1'b0, ~B} + 9'd1 :
											 {1'b0, A} - 9'd1;

    assign F = result [7:0];

    assign Cout = result[8];
endmodule