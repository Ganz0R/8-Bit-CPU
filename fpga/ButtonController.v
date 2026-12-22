module ButtonController(clk, KEY, Pulse);

    // Declaring inputs
    input clk, KEY;

    // Declaring output
    output Pulse;

    // Declaring memory elements
    reg sync1 = 1'b1;
    reg sync2 = 1'b1;
    reg previous = 1'b1;

    // Synchronization and previous state
    always @(posedge clk)
    begin
        sync1 <= KEY;
        sync2 <= sync1;
        previous <= sync2;
    end

    // Falling-edge detection
    assign Pulse = previous & ~sync2;

endmodule
