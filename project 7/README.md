# 1-to-4 Demultiplexer using Verilog

## Overview

This project implements a **1-to-4 Demultiplexer (DEMUX)** using Verilog HDL.

A demultiplexer routes one input signal to one of four output lines based on a 2-bit select signal.

---

## Truth Table

| Input | Select | Y0 | Y1 | Y2 | Y3 |
|------:|:------:|:--:|:--:|:--:|:--:|
|1|00|1|0|0|0|
|1|01|0|1|0|0|
|1|10|0|0|1|0|
|1|11|0|0|0|1|
|0|XX|0|0|0|0|

---

## Project Structure

```
Verilog-Demultiplexer/
│── README.md
│── LICENSE
│── .gitignore
│
├── src/
│   └── demux1x4.v
│
├── testbench/
│   └── demux1x4_tb.v
│
└── simulation/
    ├── demux.vcd
    ├── simulation_output.txt
    └── waveform.png
```

---

## Features

- 1-to-4 Demultiplexer
- Behavioral Verilog implementation
- Self-checking simulation using a testbench
- GTKWave-compatible waveform generation

---

## Software Requirements

- Icarus Verilog
- GTKWave

---

## Compile

```bash
iverilog -o demux src/demux1x4.v testbench/demux1x4_tb.v
```

---

## Run Simulation

```bash
vvp demux
```

---

## View Waveform

```bash
gtkwave demux.vcd
```

---

## Expected Results

| Select | Active Output |
|:------:|:-------------:|
|00|Y0|
|01|Y1|
|10|Y2|
|11|Y3|

---

## Applications

- Data Routing
- Digital Communication Systems
- Memory Address Decoding
- Embedded Systems
- Computer Architecture

---

## Future Improvements

- Parameterized N-output Demultiplexer
- Gate-level implementation
- FPGA implementation
- Automatic verification with assertions

---

## Author

Your Name