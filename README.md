
# 8-bit Single-Cycle RISC Processor

Academic implementation of a modular 8-bit single-cycle RISC processor in Verilog, developed and verified using Xilinx Vivado.

## Overview

The processor uses a Harvard architecture with separate instruction and data memories and follows a simplified MIPS-inspired instruction set.

The RTL design was implemented as part of an academic Computer Systems Architecture project, following laboratory specifications and guidance.

## Architecture

The design is organized into several Verilog modules:

- Arithmetic Logic Unit (`UAL.v`)
- Register File (`RF8x8.v`)
- Control Unit (`UC.v`)
- Data Unit / Datapath (`UD.v`)
- Execution Block (`BE.v`)
- Instruction Address Calculation Block (`BCA.v`)
- Instruction Memory (`MI.v`)
- Data Memory (`MD.v`)
- Program Counter logic
- Multiplexers and supporting combinational/sequential modules

### RTL Schematic

![RTL schematic](docs/images/rtl-schematic.png)

## Supported Operations

The processor implements a simplified RISC instruction set including:

- Logical operations: AND, OR, NOR
- Arithmetic operations: ADD, SUB
- Comparison operations: SLT, SLTU
- Immediate operations
- Load and store operations
- Conditional branch (`BEQ`)
- Unconditional jump (`J`)

## Verification

Functional simulation and waveform-based verification were performed using Verilog testbenches provided as part of the laboratory material.

### Simulation Example

![Simulation waveform](docs/images/simulation.png)

## FPGA Implementation

The design was synthesized and implemented in Xilinx Vivado targeting a Xilinx Artix-7 FPGA.

The implementation flow included:

- RTL synthesis
- Placement
- Routing
- XDC clock constraints
- Timing analysis

The design was not deployed or tested on a physical FPGA board.

### Implemented Design

![Implemented design](docs/images/implemented-design.png)

## Project Structure

```text
.
├── src/
│   ├── TOP.v
│   ├── uP.v
│   ├── UC.v
│   ├── UD.v
│   ├── BE.v
│   ├── UAL.v
│   ├── RF8x8.v
│   ├── BCA.v
│   ├── MI.v
│   ├── MD.v
│   └── ...
├── testbench/
│   └── tb_TOP.v
├── constraints/
│   └── timing.xdc
├── docs/
│   └── images/
└── README.md
