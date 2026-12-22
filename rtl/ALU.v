module ALU(A, B, S, F, Cout);
    /*
    Declaring Inputs and Outputs
    A: First 8-bit operand
    B: Second 8-bit operand
    S: 3-bit selector control
    F: 8-bit result
    Cout: Carry bit
    */

    input [7:0] A, B;
    input [2:0] S;
    output [7:0] F;
    output Cout;

    // Wires to hold the outputs of both the MathUnit and LogicUnit
    wire [7:0] math_result, logic_result;

    // Wire to hold the carry output
    wire math_cout;

    // Instantiating the MathUnit and LogicUnit modules
    MathUnit math_unit(
        .A(A),
        .B(B),
        .S(S[1:0]),
        .F(math_result),
        .Cout(math_cout)
    );

    LogicUnit logic_unit(
        .A(A),
        .B(B),
        .S(S[1:0]),
        .F(logic_result)
    );

    // Select which result to output based on the value of S[2]
    assign F = (S[2] == 1'b0) ? math_result : logic_result;

    // Select which carry to output based on the value of S[2]
    assign Cout = (S[2] == 1'b0) ? math_cout : 1'b0;

endmodule
