# 4-bit ALU (Arithmetic Logic Unit)

## Overview

This project implements a simple **4-bit combinational ALU** in Verilog along with a **self-checking testbench**. The ALU performs a set of arithmetic and logical operations based on a 4-bit opcode and produces an 8-bit result.

The testbench verifies the functionality using both directed test cases and randomized testing.

## Features

* 4-bit input operands (`A` and `B`)
* 4-bit opcode selection
* 8-bit output result
* Arithmetic operations:

  * Addition
  * Subtraction
  * Multiplication
  * Division (with divide-by-zero protection)
* Logical operations:

  * AND
  * OR
  * XOR
  * NAND
  * NOR
  * XNOR
* Self-checking testbench
* Directed and randomized verification

## Files

* **ALU_top.v** – Verilog implementation of the 4-bit ALU.
* **ALU_tb.v** – Self-checking testbench with directed and randomized test cases.

## Operation Table

| Opcode | Operation      |
| -----: | -------------- |
|      0 | Addition       |
|      1 | Subtraction    |
|      2 | Multiplication |
|      3 | Division       |
|      4 | AND            |
|      5 | OR             |
|      6 | XOR            |
|      7 | NAND           |
|      8 | NOR            |
|      9 | XNOR           |
| Others | Output = 0     |

## Verification

The testbench includes:

* Directed test cases for key arithmetic operations.
* Divide-by-zero validation.
* Randomized testing across all supported opcodes.
* Automatic comparison of DUT output with the expected result.
* Error reporting for any mismatches during simulation.

## Notes

* The design is purely combinational and does not use a clock.
* The output width is 8 bits to accommodate multiplication results.
* Unsupported opcodes produce a default output of `0`.
