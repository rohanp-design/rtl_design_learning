# 4-Bit Up Counter (Verilog)

## Overview

This project implements a **4-bit synchronous up counter** using **Verilog HDL**. The counter increments its value by one on every positive edge of the clock and includes an **asynchronous active-low reset** that clears the counter to `0000`.

## Features

* 4-bit binary up counter
* Positive-edge triggered clock
* Asynchronous active-low reset (`rst_n`)
* Functional simulation with waveform verification
* Simple Verilog testbench for validation

## Files

* `up_counter_4bit.v` – Verilog RTL implementation of the 4-bit up counter
* `up_counter_4bit_tb.v` – Testbench used for functional simulation

## Operation

* When `rst_n = 0`, the counter is immediately reset to `0000`.
* When `rst_n = 1`, the counter increments by one on every rising edge of the clock.
* After reaching `1111` (15), the counter wraps around to `0000`.

## Simulation

The testbench:

* Generates a periodic clock.
* Applies an active-low reset at the start of the simulation.
* Releases the reset and allows the counter to count automatically.
* Displays the counter value using `$monitor` and verifies the output through simulation waveforms.

## Tools Used

* Verilog HDL
* Xilinx Vivado Simulator (or any Verilog-compatible simulator)
