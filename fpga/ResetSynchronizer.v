module ResetSynchronizer(clk, KEY, reset);

    // Declaring inputs
    input clk, KEY;

    // Declaring output
    output reset;

    // Declaring memory elements
    reg sync1 = 1'b0;
    reg sync2 = 1'b0;

    // Synchronizing the reset button
    always @(posedge clk)
    begin
        sync1 <= KEY;
        sync2 <= sync1;
    end

    // Convert active-low to active-high
    assign reset = ~sync2;

endmodule
