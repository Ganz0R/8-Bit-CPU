module LogicUnit(A, B, S, F);
    /*
    Declaring Inputs and Outputs
    A: First 8-bit Operand
    B: Second 8-bit operand
    S: Selector Control
    F: 8-bit Result
    */
    input [7:0] A, B;
    input [1:0] S;
    output [7:0] F;

    /*
    Selecting the operation based on the value of S
    00: AND operation between A and B
    01: OR operation between A and B
    10: XOR operation between A and B
    11: NOT operation on A
    */
    assign F = (S == 2'b00) ? (A & B) :
               (S == 2'b01) ? (A | B) :
               (S == 2'b10) ? (A ^ B) :
                              ~A;
endmodule
