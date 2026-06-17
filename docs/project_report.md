# FPGA-Based Traffic Light Controller - Project Report

## Objective

The objective of this project is to design and verify an FPGA-based traffic light controller using SystemVerilog and FSM design.

## FSM States

| Code | State | Meaning |
|---|---|---|
| 000 | S_NS_GREEN | North-South Green, East-West Red |
| 001 | S_NS_YELLOW | North-South Yellow, East-West Red |
| 010 | S_EW_GREEN | East-West Green, North-South Red |
| 011 | S_EW_YELLOW | East-West Yellow, North-South Red |
| 100 | S_PED_WALK | Pedestrian Walk |
| 101 | S_ALL_RED | Emergency All Red |
| 110 | S_NIGHT_BLINK | Night Blinking Yellow |

## RTL Explanation

The RTL design uses a finite-state machine, timer counter, clock-enable input, and output decoder. The FSM changes states based on timer expiry and special inputs such as pedestrian request, emergency, and night mode.

## Testbench Explanation

The testbench verifies reset, normal traffic sequence, pedestrian request, emergency mode, and night blinking mode.

## Waveform Result

The expected waveform shows state transition:

```text
000 → 001 → 010 → 011