`timescale 1ns/1ps
// Additional regression bench; original CPU and benches are unchanged.
module CPU_selfcheck_tb;
    reg clk = 0;
    reg reset = 1;
    reg Step_EN = 0;
    wire [7:0] PC, WriteData;
    wire [15:0] Instruction;
    wire WE, PC_EN;

    CPU dut (.clk(clk), .reset(reset), .Step_EN(Step_EN),
             .PC(PC), .Instruction(Instruction), .WriteData(WriteData),
             .WE(WE), .PC_EN(PC_EN));
    always #5 clk = ~clk;

    task check_regs;
        input [7:0] r0, r1, r2, r3;
        begin
            if (dut.datapath.register_file.registers[0] !== r0 ||
                dut.datapath.register_file.registers[1] !== r1 ||
                dut.datapath.register_file.registers[2] !== r2 ||
                dut.datapath.register_file.registers[3] !== r3)
                $fatal(1, "Register mismatch at PC=%h", PC);
        end
    endtask

    task step;
        input [7:0] before_pc;
        input [15:0] word;
        input [7:0] result;
        begin
            @(negedge clk);
            Step_EN = 1;
            #1;
            if (PC !== before_pc || Instruction !== word ||
                WriteData !== result || WE !== 1'b1 || PC_EN !== 1'b1)
                $fatal(1, "Decode/writeback mismatch at PC=%h", PC);
            @(posedge clk);
            #1;
            if (PC !== before_pc + 8'd1)
                $fatal(1, "PC failed to increment");
            @(negedge clk);
            Step_EN = 0;
            @(posedge clk);
            #1;
            if (PC !== before_pc + 8'd1 || WE !== 1'b0 || PC_EN !== 1'b0)
                $fatal(1, "Paused state failed");
        end
    endtask

    initial begin
        repeat (2) @(posedge clk);
        #1;
        if (PC !== 0) $fatal(1, "Reset PC failed");
        check_regs(0,0,0,0);
        @(negedge clk); reset = 0;
        repeat (2) @(posedge clk);
        #1;
        if (PC !== 0) $fatal(1, "Idle PC failed");
        check_regs(0,0,0,0);
        step(0,16'h2005,5);  check_regs(5,0,0,0);
        step(1,16'h240A,10); check_regs(5,10,0,0);
        step(2,16'h0840,15); check_regs(5,10,15,0);
        step(3,16'h1D00,5);  check_regs(5,10,15,5);
        step(4,16'h3840,0);  check_regs(5,10,0,5);
        step(5,16'h4C40,15); check_regs(5,10,0,15);
        @(negedge clk); Step_EN = 1;
        repeat (3) begin
            @(posedge clk); #1;
            if (PC !== 8'h06 || Instruction !== 16'hFFFF ||
                WE !== 1'b0 || PC_EN !== 1'b0)
                $fatal(1, "Unsupported opcode failed to hold");
            check_regs(5,10,0,15);
        end
        @(negedge clk); reset = 1;
        @(posedge clk); #1;
        if (PC !== 0) $fatal(1, "Second reset PC failed");
        check_regs(0,0,0,0);
        $display("PASS: reset, six instructions, pause and unsupported opcode");
        $finish;
    end
    // Waveform generation
initial begin
    $dumpfile("build/cpu_waveform.vcd");
    $dumpvars(0, CPU_selfcheck_tb);
end
endmodule
