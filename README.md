# Single-Cycle RISC-V RV32I Processor

A 32-bit single-cycle RISC-V processor implemented using SystemVerilog. The project focuses on understanding processor architecture, RTL design, instruction execution, and hardware module integration.

## Overview

This project implements a modular single-cycle RISC-V processor based on the RV32I architecture.

Each instruction is processed through the following stages within a single clock cycle:

1. Instruction Fetch
2. Instruction Decode
3. Execute
4. Memory Access
5. Write Back

The processor integrates individual hardware modules to perform instruction execution, arithmetic and logical operations, memory access, and control-flow operations.

## Architecture

The processor consists of the following RTL modules:

| Module | Description |
|---|---|
| Program Counter (PC) | Maintains the address of the current instruction |
| Instruction Memory | Stores and provides instructions to the processor |
| Register File | Provides source operands and stores register results |
| Immediate Generator | Generates sign-extended immediate values |
| Control Unit | Generates control signals based on the instruction opcode |
| ALU Control | Determines the ALU operation |
| ALU | Performs arithmetic, logical, shift, and comparison operations |
| Data Memory | Supports load and store operations |
| Branch Control | Handles branch decisions and next-PC selection |

## Features

- 32-bit RISC-V datapath.
- Modular SystemVerilog RTL implementation.
- Instruction fetch and decode.
- Arithmetic and logical operations.
- Immediate generation for different instruction formats.
- Register-to-register and immediate-based operations.
- Load and store operations.
- Conditional branch handling.
- Register file with x0 hardwired to zero.
- Testbench-based functional simulation.

## Instruction Support

The implementation includes testing of:

- Arithmetic instructions
- Logical instructions
- Load and Store instructions
- Conditional Branch instructions

*Note: Refer to the RTL and testbench for the exact instruction subset implemented.*

## Project Structure

```text
single-cycle-risc-v-processor/
│
├── rtl/
│   ├── PC
│   ├── Instruction Memory
│   ├── Register File
│   ├── Immediate Generator
│   ├── Control Unit
│   ├── ALU Control
│   ├── ALU
│   ├── Data Memory
│   └── Top Module
│
├── tb/
│   └── Testbenches
│
├── waveform/
│   └── Simulation Waveforms
│
└── README.md
```

## Tools Used

- **Language:** SystemVerilog
- **Simulation:** Icarus Verilog
- **Waveform Analysis:** GTKWave

## Simulation

The processor was functionally simulated using Icarus Verilog.

General simulation workflow:

1. Compile the RTL modules and testbench.
2. Execute the generated simulation.
3. Generate VCD waveform files.
4. Open the waveform files in GTKWave.
5. Observe internal signals and verify instruction execution.

Example commands:

```bash
iverilog -g2012 -o sim_out <RTL_FILES> <TESTBENCH_FILE>

vvp sim_out

gtkwave <WAVEFORM_FILE>.vcd
```

Replace the placeholders with the actual filenames in the repository.

## Verification

The processor was tested using a SystemVerilog testbench.

Simulation was used to examine:
- Instruction execution.
- ALU operations and results.
- Register updates.
- Load and store behaviour.
- Branch decisions.
- Internal processor signals through waveform analysis.

## Learning Outcomes

- Understanding of RISC-V instruction formats and datapath organization.
- RTL design and integration of processor components.
- Control signal generation and instruction decoding.
- Functional verification using SystemVerilog testbenches.
- Debugging and waveform analysis using GTKWave.

---

**Status:** RTL implementation and functional simulation.

**Note:** This project focuses on RTL design and simulation. Synthesis and physical design implementation have not been performed.
# pipelined-processor
