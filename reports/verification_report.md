# Verification Report

## Simulator

- Icarus Verilog
- GTKWave

## Verification Components

- Self-Checking Testbench
- Assertions
- Scoreboard
- Functional Coverage
- Waveform Dumping

---

## Test Cases

| Test Case | Status |
|------------|---------|
| Reset Verification | PASS |
| Motion Detection | PASS |
| Darkness Detection | PASS |
| Automatic Light Control | PASS |
| Temperature-Based Fan Control | PASS |
| Security Alarm | PASS |
| UART Override | PASS |
| Combined Sensor Operation | PASS |

---

## Assertions

| Assertion | Result |
|------------|---------|
| Alarm Trigger Check | PASS |
| Temperature Condition Check | PASS |

---

## Coverage

### Covered Conditions

- Motion Detection
- Darkness Detection
- Temperature High
- Security Mode
- Door Open

Coverage Goal: 100%

---

## Generated Artifacts

- smart_home.vcd
- simulation log
- scoreboard summary

---

## Conclusion

All planned functionality was verified successfully.

The design passed reset, automation,
security, and manual override tests.