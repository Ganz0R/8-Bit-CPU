# 8-Bit CPU Design

**Author:** Adri Ganz  
**Language:** Verilog HDL  
**Target FPGA:** Terasic DE10-Lite (MAX 10)  
**Current Version:** 1.0

## Project Overview

This project focuses on the design and implementation of an
8-bit processor using Verilog HDL. The project was developed
to gain a deeper understanding of computer architecture,
digital logic design, and hardware description languages.

The processor features a modular single-cycle architecture
and a custom 16-bit instruction set architecture (ISA).
Its functionality was verified through RTL simulation and
demonstrated on a Terasic DE10-Lite FPGA board.

## Objectives

- Understand the fundamental components of a processor.
- Design a custom instruction set architecture.
- Implement a modular processor using Verilog HDL.
- Verify processor functionality through RTL simulation.
- Demonstrate the processor on an FPGA.

## Features

| Component | Specification |
|-----------|---------------|
| Architecture | Single-cycle |
| Datapath width | 8 bits |
| Instruction width | 16 bits |
| Opcode width | 4 bits |
| Register file | Four 8-bit registers |
| Program counter | 8 bits |
| Instruction memory | 256 addressable 16-bit words |
| ALU operations | 8 |
| Supported instructions | 5 |
| FPGA system clock | 50 MHz |