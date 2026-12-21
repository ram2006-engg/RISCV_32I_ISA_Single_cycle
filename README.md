# Single-Cycle RISC-V Processor (RV32I Subset)

A modular, 32-bit single-cycle RISC-V processor designed in Verilog and simulated in Xilinx Vivado. The processor implements a selected subset of RV32I instructions and executes a program stored in instruction memory. Each instruction completes in one clock cycle.

## Supported instructions

| Format | Instructions | Purpose |
| --- | --- | --- |
| R-type | `add`, `sub`, `and`, `or`, `slt` | Register-to-register arithmetic and logic |
| I-type | `addi`, `lw` | Immediate arithmetic and word load |
| S-type | `sw` | Word store |
| B-type | `beq` | Conditional branch |
| J-type | `jal` | Jump and save `PC + 4` |

This is an **RV32I subset**, not an implementation of every RV32I instruction.

## Architecture

The design is organized into separately testable Verilog modules: a program counter, instruction memory, register file, immediate extender, control unit, ALU, data memory, PC adders, and datapath multiplexers. A top-level datapath module connects them.

- The PC addresses instruction memory, which returns a 32-bit instruction.
- The control unit decodes the opcode and, for R-type instructions, the function fields. It selects the ALU operation, immediate format, memory write enable, register write enable, and next-PC path.
- The ALU performs arithmetic and logic operations. For `lw` and `sw`, its result is the data-memory address; for `beq`, its zero result determines whether the branch is taken.
- The write-back mux selects the ALU result, data-memory read value, or `PC + 4` (for `jal`) to write into the register file.
- The next-PC mux selects either `PC + 4` or `PC + immediate` for a taken branch or jump.

Instruction memory is byte-addressed and stores the program as little-endian bytes. The example ROM has 64 byte locations. Data memory contains 64 32-bit words; the current tests use aligned word addresses.

### Implemented datapath

The Vivado RTL schematic below shows the connected modules in this project. In particular, the write-back mux has **three** sources: the ALU result, data-memory read data, and `PC + 4` for `jal`.

![Vivado RTL schematic of the connected processor modules](images/vivado-rtl-schematic.webp)

### Design references

The following conceptual single-cycle datapath helped guide the design. It depicts only a **two-input** result mux, so it does *not* show the additional `PC + 4` write-back path needed by this project's `jal` implementation.

![Reference single-cycle RISC-V datapath](images/reference-datapath.webp)

The instruction-format diagram shows the field positions for R-, I-, S-, B-, U-, and J-type encodings. This processor implements the instructions listed above; displaying the U-type layout does not mean U-type instructions are supported.

![Reference RISC-V instruction formats](images/instruction-formats.webp)

This decoder table is another **reference**, not the implemented control-unit truth table. It uses a separate `ALUOp` and four-bit ALU control, whereas this project decodes directly to a three-bit `ALU_ctrl` and uses a two-bit `Result_Src`. The reference table also omits `jal`; use the actual RTL to determine the project's control signals.

![Reference main-decoder and ALU-decoder truth tables](images/reference-decoder-tables.webp)

## Simulation and verification

Individual modules were checked with directed Verilog testbenches before integration. The complete processor was then simulated with programs stored in instruction memory.

One small learning program demonstrates register write-back and addition:

```asm
addi x1, x0, 4    # x1 = 4
addi x2, x0, 3    # x2 = 3
add  x3, x1, x2   # x3 = 7
```

An earlier end-to-end ROM program exercised all ten supported instructions. Its simulation checked arithmetic results, `sw` followed by `lw`, a taken `beq` that skips an instruction, and `jal` jumping while writing the return address (`PC + 4`). The directed testbench reported a pass for that program.

To run a simulation in Vivado:

1. Add the processor modules to **Design Sources** and the appropriate testbench to **Simulation Sources**.
2. Set the processor datapath as the design top and the selected testbench as the simulation top.
3. Run **Behavioral Simulation**. The testbench supplies `clk` and `reset`; the instruction memory supplies the program.
4. Inspect the PC, fetched instruction, control signals, ALU result, and register-file values. For the three-instruction program above, check that `x3` becomes `7` after the third execution edge.

The ROM contents determine which test program runs. If you replace the program, update the testbench's expected values accordingly.

## Scope

This is a learning-focused single-cycle implementation. It uses a fixed program in a small instruction ROM and does not implement the complete RV32I ISA, a pipeline, or exception handling. The current memory model and test programs assume aligned word accesses.

## Future work

- Rewrite the processor modules in SystemVerilog and develop a more thorough SystemVerilog verification environment, including tests for all supported instructions and branch, jump, and memory corner cases.
- Synthesize and implement the design for an FPGA, then validate its behavior on hardware. FPGA operation is a **future goal**, not a result claimed by the current Vivado simulations.
