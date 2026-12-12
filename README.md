# 4-Stage Pipelined RISC-V Processor

## Overview

This project focuses on the design and implementation of a 4-stage pipelined RISC-V processor using SystemVerilog.

The processor is developed by extending an existing single-cycle RISC-V processor architecture into a pipelined architecture. The objective is to understand instruction execution across multiple stages and implement pipeline registers for transferring data and control signals between stages.

## Architecture

The processor is organized into four stages:

1. **Instruction Fetch (IF)**
   - Program Counter (PC)
   - Instruction Memory
   - PC + 4 calculation

2. **Instruction Decode (ID)**
   - Control Unit
   - Register File
   - Immediate Generator
   - ALU Control

3. **Execute (EX)**
   - ALU
   - ALU Input Multiplexer
   - Branch Target Address Calculation
   - Branch Control

4. **Memory Access and Write Back (MEM + WB)**
   - Data Memory
   - Write Back Multiplexer
   - Register File Write Back

## Pipeline Registers

Three pipeline registers are used to transfer information between the four stages:

- **IF/ID:** Stores the fetched instruction and its corresponding PC.
- **ID/EX:** Stores decoded operands, immediate values, instruction information, and control signals.
- **EX/WB:** Stores execution results, memory-related information, destination register information, and the control signals required by the final stage.

## Key Modules

| Module | Description |
|---|---|
| `pc` | Maintains the program counter |
| `inst_mem` | Stores and provides instructions |
| `control` | Generates control signals |
| `Register_Pipeline` | Supports register reads and write-back |
| `imm_gen` | Generates immediate values |
| `alu_control` | Generates ALU operation selection |
| `alu` | Performs arithmetic and logical operations |
| `data_mem` | Handles memory read and write operations |
| `mux_alu` | Selects the second ALU operand |
| `mux_wb` | Selects ALU or memory data for write-back |
| `if_id` | IF-to-ID pipeline register |
| `id_ex` | ID-to-EX pipeline register |
| `ex_wb` | EX-to-MEM/WB pipeline register |

## Supported Instruction Subset

The current control-unit implementation covers:

- R-Type: ADD, SUB, AND, OR, XOR
- I-Type: ADDI
- Load: LW
- Store: SW
- Branch: BEQ

The ALU also contains implementations for additional operations, including shifts and signed/unsigned comparisons, but these are not all decoded by the current control unit.

## Design Features

- Four-stage pipelined architecture.
- Separate pipeline registers between execution stages.
- Combinational register-file reads and synchronous writes.
- ALU-based arithmetic and logical operations.
- Separate instruction and data memories.
- Branch decision and target-address calculation in the EX stage.
- Write-back selection between ALU results and memory data.
- WB-to-EX forwarding path in the current implementation.

## Tools and Technologies

- SystemVerilog
- Icarus Verilog
- GTKWave
- Visual Studio Code
- Git and GitHub

## Project Structure

```text
Pipelined_RISC_V/
│
├── rtl/
│   ├── adder.sv
│   ├── alu.sv
│   ├── alu_control.sv
│   ├── control.sv
│   ├── data_mem.sv
│   ├── if_id.sv
│   ├── id_ex.sv
│   ├── ex_wb.sv
│   ├── imm_gen.sv
│   ├── inst_mem.sv
│   ├── mux_alu.sv
│   ├── mux_pc.sv
│   ├── mux_wb.sv
│   ├── pc.sv
│   ├── Register_Pipeline.sv
│   └── pipelined_processor.sv
│
├── tb/
│
├── waveform/
│
└── README.md
```

## Project Status

The processor is under development. The current implementation establishes the four-stage datapath and pipeline-register structure. Further integration, simulation, and verification are required to validate complete instruction execution and pipeline hazard handling.

## Objective

To understand and implement the transition from a single-cycle processor to a pipelined RISC-V architecture, with emphasis on datapath organization, control-signal propagation, pipeline registers, and instruction execution.
