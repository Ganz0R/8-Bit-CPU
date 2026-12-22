#!/usr/bin/env bash

# Stop execution if a command fails
set -e

# Navigate to the project root
cd "$(dirname "$0")/.."

# Create the build directory
mkdir -p build

# Compile the CPU
echo "Compiling CPU..."

iverilog -g2012 \
    -s CPU_selfcheck_tb \
    -o build/cpu_sim.vvp \
    rtl/*.v \
    testbench/CPU_selfcheck_tb.v

# Execute the simulation
echo "Running simulation..."

vvp build/cpu_sim.vvp

echo "Simulation completed successfully."