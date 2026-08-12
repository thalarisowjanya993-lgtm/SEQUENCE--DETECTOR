# Sequence Detector Using Verilog

## Overview

This project implements a **Sequence Detector** using Verilog HDL.

The design detects the binary sequence **1011** from a serial input stream. A Finite State Machine (FSM) is used to keep track of the input sequence and generate a detection signal when the complete sequence is received.

The detector supports **overlapping sequences**, meaning a new sequence can begin before the previous detected sequence has completely separated from the input stream.

The project includes Verilog RTL code, a testbench, Icarus Verilog simulation, and GTKWave waveform generation.

## Features

* Verilog HDL implementation
* Finite State Machine based design
* Detects the `1011` sequence
* Serial one-bit input
* Overlapping sequence detection
* Synchronous reset
* Self-checking testbench
* Icarus Verilog simulation
* VCD waveform generation
* GTKWave waveform analysis

## Project Structure

```text
sequence-detector/
├── README.md
├── rtl/
│   └── sequence_detector.v
├── tb/
│   └── sequence_detector_tb.v
└── sim/
    └── sequence_detector.vcd
```

## Objective

The main objective of this project is to design a sequential digital circuit that can identify a predefined binary pattern in a serial stream.

The sequence being detected is:

```text
1011
```

When the complete sequence is detected, the output `detected` becomes HIGH.

## Working Principle

The sequence detector uses a Finite State Machine with five states.

```text
S0 → S1 → S2 → S3 → S4
```

Each state represents how much of the required sequence has already been detected.

### State S0

No part of the sequence has been detected.

```text
S0
```

If the input is `1`, the controller moves to S1.

### State S1

The first bit `1` has been detected.

```text
1
```

If the next input is `0`, the controller moves to S2.

### State S2

The sequence `10` has been detected.

```text
10
```

If the next input is `1`, the controller moves to S3.

### State S3

The sequence `101` has been detected.

```text
101
```

If the next input is `1`, the controller moves to S4.

### State S4

The complete sequence has been detected.

```text
1011
```

The `detected` output becomes HIGH.

## State Diagram

```text
                         1
                    +----------+
                    |          |
                    v          |
                 +-----+       |
          0      | S1  |-------+
       +-------->|  1  |
       |         +--+--+
       |            |
       |            | 0
       |            v
    +--+--+       +-----+
    | S0  |       | S2  |
    |     |       | 10  |
    +--+--+       +--+--+
       ^             |
       |             | 1
       |             v
       |          +-----+
       |          | S3  |
       |          | 101 |
       |          +--+--+
       |             |
       |             | 1
       |             v
       |          +-----+
       +----------| S4  |
                  | 1011|
                  +-----+
                     |
                     |
                     v
                detected = 1
```

## Input and Output

| Signal     | Direction | Description                       |
| ---------- | --------- | --------------------------------- |
| `clk`      | Input     | System clock                      |
| `rst`      | Input     | Reset signal                      |
| `din`      | Input     | Serial input bit                  |
| `detected` | Output    | Goes HIGH when `1011` is detected |

## Example

For the input sequence:

```text
1 0 1 1
```

the detector recognizes:

```text
1011
```

and produces:

```text
0 0 0 1
```

The output becomes HIGH after the final `1` of the sequence is received.

## Overlapping Detection

The detector supports overlapping sequences.

For example:

```text
Input:

1 0 1 1 0 1 1

    1 0 1 1
          1 0 1 1
```

The sequence `1011` occurs twice.

Therefore, the detector can recognize both occurrences.

## Verification

The testbench verifies:

* Correct detection of `1011`
* No false detection for an incorrect sequence
* Overlapping sequence detection
* Reset behavior
* Output behavior

The testbench also generates a VCD waveform for analysis.

## Simulation Using Icarus Verilog

Compile the RTL and testbench:

```bash
iverilog -o sequence_sim rtl/sequence_detector.v tb/sequence_detector_tb.v
```

Run the simulation:

```bash
vvp sequence_sim
```

## Expected Simulation Output

The terminal should display messages similar to:

```text
PASS: Sequence 1011 detected
PASS: No false detection
PASS: First 1011 detected
PASS: Second 1011 detected
--------------------------------------
ALL SEQUENCE DETECTOR TESTS PASSED
--------------------------------------
```

## Waveform Simulation

The testbench generates:

```text
sequence_detector.vcd
```

Open the waveform using GTKWave:

```bash
gtkwave sequence_detector.vcd
```

Add the following signals:

```text
clk
rst
din
detected
state
```

The waveform should show `detected` going HIGH when the input pattern `1011` is completed.

## Applications

Sequence detectors are used in:

* Digital communication systems
* Serial data processing
* Pattern recognition
* Protocol detection
* Error detection
* Control systems
* Digital electronics
* FPGA and ASIC designs

## Advantages

* Simple FSM-based implementation
* Easy to understand and modify
* Supports overlapping sequences
* Requires minimal hardware
* Suitable for FPGA implementation
* Easy to verify using simulation

## Tools Used

* **HDL:** Verilog
* **Simulator:** Icarus Verilog
* **Waveform Viewer:** GTKWave
* **Version Control:** Git/GitHub

## Future Improvements

The project can be extended to:

* Detect different binary sequences
* Detect multiple sequences
* Add programmable sequence input
* Implement a non-overlapping detector
* Add SystemVerilog assertions
* Add functional coverage
* Implement the design on an FPGA

## Conclusion

The Sequence Detector project demonstrates the use of a **Finite State Machine in Verilog** to recognize a predefined binary sequence. The implemented design detects the `1011` pattern from a serial input stream and supports overlapping sequence detection.

The Verilog testbench verifies the design functionality, while Icarus Verilog and GTKWave are used for simulation and waveform analysis.
