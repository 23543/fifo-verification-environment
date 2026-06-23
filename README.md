# Synchronous FIFO Verification Environment

## Project Overview

This project implements and verifies a synchronous FIFO (First In First Out) memory using Verilog.

The FIFO supports:

- Write operations
- Read operations
- Full flag generation
- Empty flag generation
- Overflow detection
- Underflow detection

Verification was performed using a self-checking Verilog testbench with assertions, coverage tracking, and waveform analysis.

---

## FIFO Architecture

### Inputs

| Signal | Description |
|----------|-------------|
| clk | System clock |
| rst_n | Active-low reset |
| wr_en | Write enable |
| rd_en | Read enable |
| data_in | Input data |

### Outputs

| Signal | Description |
|----------|-------------|
| data_out | Output data |
| full | FIFO full flag |
| empty | FIFO empty flag |
| overflow | Write attempted on full FIFO |
| underflow | Read attempted on empty FIFO |

---

## Verification Strategy

The FIFO was verified using directed test cases.

Verification checks include:

- Reset functionality
- Write operation
- Read operation
- Empty flag assertion
- Full flag assertion
- Overflow condition
- Underflow condition

---

## Test Cases Executed

| Test Case | Result |
|------------|---------|
| Reset Test | PASS |
| Write Test | PASS |
| Read Test | PASS |
| Empty Flag Test | PASS |
| Full Flag Test | PASS |
| Overflow Test | PASS |
| Underflow Test | PASS |

---

## Assertions

The testbench includes assertion-style checks:

- Read on Empty FIFO
- Write on Full FIFO

These conditions are reported during simulation.

---

## Coverage Report

Simulation Coverage Results:

```
FULL HIT      = 1
EMPTY HIT     = 1
OVERFLOW HIT  = 1
UNDERFLOW HIT = 1
```

All major FIFO operating conditions were exercised.

---

## Waveform Results

### Reset Verification

![Reset Test](screenshots/reset_test.png)

### Read / Write Verification

![Read Write Test](screenshots/read_write_test.png)

### Overflow / Underflow Verification

![Error Conditions](screenshots/error_conditions.png)

---

## Tools Used

- Verilog
- Icarus Verilog
- GTKWave
- Git
- GitHub

---

## Project Structure

```
FIFO_Verifications_project/
│
├── rtl/
│   └── fifo.v
│
├── tb/
│   └── fifo_tb.v
│
├── waves/
│   └── fifo_wave.vcd
│
├── screenshots/
│   ├── reset_test.png
│   ├── read_write_test.png
│   └── error_conditions.png
│
├── coverage/
├── docs/
├── scripts/
│
└── README.md
```

---

## Future Improvements

- SystemVerilog Assertions (SVA)
- Functional Coverage using Covergroups
- Randomized Verification
- Scoreboard Architecture
- UVM-based Verification Environment

---

## Author
S M Sarveswaran 