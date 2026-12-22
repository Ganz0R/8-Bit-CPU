module LastWriteRegister(
    clk, reset, WE, WriteData, LastWrite
);

    // Declaring inputs
    input clk, reset, WE;
    input [7:0] WriteData;

    // Declaring output
    output reg [7:0] LastWrite;

    always @(posedge clk)
    begin
        if (reset)
            LastWrite <= 8'd0;

        else if (WE)
            LastWrite <= WriteData;
    end

endmodule
