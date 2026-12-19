# Parameterized Verilog ALU

Combinational arithmetic and logic unit with a configurable WIDTH (default 8).
Inputs are a, b and the 3-bit op. Results wrap to WIDTH bits.

| op | Operation | Carry |
|---|---|---|
| 000 | a + b | carry out |
| 001 | a - b | 1 when there is no borrow |
| 010 | bitwise AND | 0 |
| 011 | bitwise OR | 0 |
| 100 | bitwise XOR | 0 |
| 101 | bitwise complement of a | 0 |
| 110 | logical left shift of a by one | old MSB |
| 111 | logical right shift of a by one | old LSB |

Overflow indicates signed two's complement overflow for addition and subtraction.
Negative reflects the result MSB. Zero indicates an all-zero result.
For example, at width 8, 0x7F + 0x01 gives 0x80 with overflow set and carry clear.

## Verification

The SystemVerilog testbench checks every operand pair for each operation
(524,288 cases at width 8). It checks all four flags and computes overflow
by comparing a wider signed result against the representable range.
Use small widths for exhaustive testing. Runtime grows fourfold per extra bit.

## Synthesis

Vivado 2022.2 out-of-context synthesis for xc7s50csga324-1 used
42 slice LUTs, 6 CARRY4 primitives and 0 registers at width 8.
These are synthesis counts before placement and routing.

## Run from the repository root

With Icarus Verilog installed, run the commands below. A successful run
prints PASS. The first mismatch stops the simulation.

~~~sh
iverilog -g2012 -s tb_alu -o sim.vvp alu.v tb_alu.sv
vvp sim.vvp
~~~

To reproduce the resource report from a Vivado command prompt, run

~~~sh
vivado -mode batch -source synth.tcl
~~~

Open utilization.rpt to inspect the device resource counts.
