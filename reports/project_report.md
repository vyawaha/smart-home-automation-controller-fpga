# Smart Home Automation Controller on FPGA

## Abstract

This project presents the design and implementation of a Smart Home Automation Controller using FPGA technology.

The controller monitors motion, light, temperature, and security sensors to automate appliance control while providing energy-efficient operation and security monitoring.

---

## Objectives

- Automated lighting
- Automated cooling
- Security monitoring
- Energy saving
- UART communication
- FPGA implementation

---

## Inputs

| Signal | Description |
|----------|-------------|
| pir | Motion Sensor |
| dark | Darkness Indicator |
| temp_high | High Temperature |
| door_open | Door Status |
| security_mode | Security Enable |

---

## Outputs

| Signal | Description |
|----------|-------------|
| light_pwm | Light Control |
| fan_pwm | Fan Control |
| ac_control | AC Control |
| alarm | Security Alarm |

---

## Methodology

Sensor data is processed by a priority-based FSM.

The FSM controls appliance outputs according to:

- Sensor conditions
- Security conditions
- Manual override requests

---

## Verification

Verification performed using:

- Testbench
- Assertions
- Coverage
- Scoreboard
- Waveform Analysis

---

## Results

The design successfully demonstrated:

- Automatic lighting
- Fan activation
- Alarm triggering
- Manual override operation

---

## Conclusion

The Smart Home Automation Controller demonstrates FPGA-based automation suitable for smart homes and industrial automation applications.