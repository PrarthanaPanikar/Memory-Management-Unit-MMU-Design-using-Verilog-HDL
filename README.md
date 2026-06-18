# Memory Management Unit (MMU) Design using Verilog HDL

## 📌 Overview

This project implements a simplified Memory Management Unit (MMU) in Verilog HDL. The MMU translates virtual addresses into physical addresses using a page table and supports fault detection mechanisms commonly used in modern computer architectures.

The design was verified through simulation using Icarus Verilog and GTKWave, and synthesized using Yosys.

---

## 📑 Table of Contents

* Overview
* Features
* MMU Architecture
* Address Format
* Page Table Entry Format
* Project Structure
* Simulation Results
* Yosys Synthesis Results
* Tools Used
* Future Improvements
* Author

---

## ✨ Features

* 16-bit Virtual Address Translation
* 16-bit Physical Address Generation
* Virtual Page Number (VPN) Extraction
* Physical Page Number (PPN) Mapping
* Page Table Lookup
* Page Fault Detection
* Protection Fault Detection
* RTL Simulation & Verification
* GTKWave Waveform Analysis
* Yosys RTL Synthesis

---

## 🏗 MMU Architecture

Virtual Address
↓
VPN Extraction
↓
Page Table Lookup
↓
Permission Check
↓
Physical Address Generation

Fault Conditions:

* Invalid Page → Page Fault
* Permission Violation → Protection Fault

---

## 📍 Address Format

### Virtual Address (16-bit)

| VPN (8-bit) | Offset (8-bit) |
| ----------- | -------------- |
| 15:8        | 7:0            |

### Physical Address (16-bit)

| PPN (8-bit) | Offset (8-bit) |
| ----------- | -------------- |
| 15:8        | 7:0            |

---

## 📋 Page Table Entry (PTE)

| Field                 | Bits |
| --------------------- | ---- |
| Valid                 | 1    |
| Read Permission       | 1    |
| Write Permission      | 1    |
| Physical Frame Number | 8    |

Total: 11 Bits

---

## 📁 Project Structure

MMU-Design-Verilog-HDL
│
├── rtl/
│ └── mmu.v
│
├── tb/
│ └── mmu_tb.v
│
├── simulation/
│ ├── synth.ys
│ └── show.ys
│
├── reports/
│ └── synthesis_report.txt
│
├── images/
│ ├── simulation_output.png
│ ├── mmu_waveform.png
│ └── architecture.png
│
└── README.md

---

## 🧪 Simulation Results

### Test 1: Valid Translation

Input:

VA = 0x1234

Output:

PA = 0xA534

Translation Valid = 1

---

### Test 2: Page Fault

Input:

VA = 0x3010

Output:

Page Fault = 1

---

### Test 3: Protection Fault

Input:

VA = 0x20AA

Write Permission Disabled

Output:

Protection Fault = 1

---

## ⚙️ Yosys Synthesis Results

Synthesis Summary:

* Number of Wires: 39
* Number of Wire Bits: 277
* Number of Ports: 7
* Number of Port Bits: 37
* Number of Cells: 30
* Multiplexer Cells: 30

---

## 🛠 Tools Used

* Verilog HDL
* OSS CAD Suite
* Icarus Verilog
* GTKWave
* Yosys
* Visual Studio Code

---

## 🚀 Future Improvements

* Translation Lookaside Buffer (TLB)
* Multi-Level Page Tables
* Cache Integration
* RISC-V Processor Integration
* MMU Performance Analysis

---

## 👩‍💻 Author

Prarthana Panikar

Computer Science Engineering Student

Interested in VLSI Design, Digital Design, Computer Architecture, AI/ML, and Embedded Systems.
