# Smart Home Automation Controller on FPGA
![Verilog](https://img.shields.io/badge/HDL-Verilog%2FSystemVerilog-blue)
![FPGA](https://img.shields.io/badge/Platform-FPGA-orange)
![Vivado](https://img.shields.io/badge/Tool-Xilinx%20Vivado-red)
![Simulation](https://img.shields.io/badge/Simulation-Icarus%20Verilog-green)
![Status](https://img.shields.io/badge/Project-Completed-success)
![License](https://img.shields.io/badge/License-MIT-lightgrey)

---

## 🔗 Repository Link

👉 GitHub Repo:  
https://github.com/vyawaha/smart-home-automation-controller-fpga.git

---

## Overview

Smart Home Automation Controller on FPGA is a VLSI/FPGA project that demonstrates how digital hardware can be used to automate household appliances using sensor inputs, control logic, finite state machines (FSMs), PWM-based dimming, scheduling, and security monitoring.

The system monitors:

- Motion Sensor (PIR)
- Light Sensor (LDR)
- Temperature Condition
- Door Sensor
- Manual Controls
- UART Commands

and controls:

- Lights
- Fans
- AC
- Relays
- Security Alarm

The design is implemented in Verilog/SystemVerilog and verified using simulation waveforms, assertions, coverage, and synthesis reports.

---

## Problem Statement

Modern homes require intelligent automation to:

- Improve energy efficiency
- Increase security
- Enhance convenience
- Enable remote control

Traditional microcontroller solutions execute sequentially.

An FPGA provides:

- Parallel processing
- Deterministic behavior
- Low latency
- Reconfigurable hardware

making it suitable for automation systems.

---

## Features

### Automation

- Motion-Based Lighting
- Darkness Detection
- Temperature-Based Fan Control
- AC Control
- Security Monitoring
- Energy Saving Logic

### Advanced Features

- PWM Light Dimming
- PWM Fan Speed Control
- Scene Presets
- Scheduler
- UART Communication
- Manual Override
- Alarm Priority Logic

### Verification Features

- Self-Checking Testbench
- Assertions
- Functional Coverage
- Waveform Verification
- Scoreboard

---

## System Architecture

Sensor Inputs
↓
Control FSM
↓
Priority Logic
↓
PWM Controllers
↓
Appliance Outputs

---

## FSM States

- IDLE
- SCHEDULE
- SENSOR_AUTO
- MANUAL
- ALARM

Priority:

ALARM
>
MANUAL
>
SENSOR_AUTO
>
SCHEDULE
>
IDLE

---

## Folder Structure

Smart-Home-Automation-FPGA/

├── rtl/
├── tb/
├── constraints/
├── scripts/
├── simulation/
├── waveforms/
├── reports/
├── docs/
├── images/
├── README.md
└── .gitignore

---

## Tools Used

### Design

- Verilog
- SystemVerilog

### Simulation

- Icarus Verilog
- GTKWave
- Vivado Simulator

### FPGA

- Xilinx Vivado

### Synthesis

- Vivado
- Yosys

---

## Simulation

### Compile

iverilog -g2012 -o smart_home_sim ...

### Run

vvp smart_home_sim

### Open Waveforms

gtkwave simulation/vcd/smart_home.vcd

---

## Verification

Verified Features:

- Reset
- Motion Detection
- Darkness Detection
- Temperature Control
- Alarm Logic
- Manual Override
- PWM Operation

---

## FPGA Implementation

1. Create Vivado Project
2. Add RTL Files
3. Add Constraints
4. Run Synthesis
5. Run Implementation
6. Generate Bitstream

---

## Screenshots

### RTL

![RTL](images/rtl_top.png)

### Simulation

![Simulation](images/simulation_console.png)

### Waveforms

![Waveform](images/waveform_pwm.png)

### Synthesis

![Synthesis](images/synthesis.png)

### Timing

![Timing](images/timing.png)

---

## Future Improvements

- ESP32 Integration
- MQTT Support
- Home Assistant Integration
- OLED Dashboard
- Voice Control
- Formal Verification
- AI-Based Energy Optimization

---

## Learning Outcomes

This project demonstrates:

- RTL Design
- FSM Design
- FPGA Design Flow
- PWM Control
- UART Communication
- Verification Methodology
- Timing Analysis
- Hardware Acceleration

---

## Author

Muktai Vyawahare

B.Tech Computer Science Engineering

FPGA / RTL / Digital Design Projects