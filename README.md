# 🚦 FPGA-Based Traffic Light Controller

![Language](https://img.shields.io/badge/Language-SystemVerilog-blue)
![Domain](https://img.shields.io/badge/Domain-VLSI%20%7C%20FPGA-green)
![Design](https://img.shields.io/badge/Design-FSM-orange)
![Simulation](https://img.shields.io/badge/Simulation-Icarus%20Verilog%20%7C%20GTKWave-purple)
![Status](https://img.shields.io/badge/Status-Simulation%20Ready-success)

## 📌 Project Overview

The **FPGA-Based Traffic Light Controller** is a VLSI/FPGA digital design project that implements a traffic signal controller for a four-way intersection using a **Finite State Machine (FSM)** in **SystemVerilog**.

The controller manages **North-South** and **East-West** traffic signals and includes support for:

- Normal traffic light sequencing
- Pedestrian walk request
- Emergency vehicle pre-emption using all-red mode
- Night blinking yellow mode
- Clock-enable based timing
- Simulation using Icarus Verilog and GTKWave
- FPGA-ready RTL design for boards such as Artix-7, Cyclone, and iCE40

This project is designed as a **GitHub proof-of-work portfolio project** for VLSI, FPGA, RTL design, and digital design learning.

---

## 🎯 Objective

The objective of this project is to design, simulate, and verify a parameterizable traffic light controller using SystemVerilog.

The project demonstrates how real-world traffic signal control can be modeled using digital logic concepts such as FSMs, counters, sequential logic, combinational logic, reset handling, testbench verification, and waveform analysis.

---

## ❓ Problem Statement

Traffic intersections require safe and predictable signal control. A poorly designed traffic signal system may create unsafe conditions, traffic delays, or inefficient road usage.

This project solves the problem by implementing a hardware-based traffic light controller that follows a fixed and safe FSM sequence while also handling special conditions such as pedestrian crossing, emergency vehicle priority, and night-time blinking mode.

---

## 🧠 Why This Project Is Important

Traffic light control is a strong FSM-based digital design project because every traffic condition can be represented as a unique state.

Example normal sequence:

```text
North-South Green
        ↓
North-South Yellow
        ↓
East-West Green
        ↓
East-West Yellow
        ↓
Repeat
```

This project connects theoretical digital design concepts with a practical real-world control system.

---

## 🏭 Industry Relevance

The concepts used in this project are commonly used in:

- Traffic control systems
- Embedded controllers
- FPGA-based automation
- Digital control systems
- Industrial automation
- Smart city infrastructure
- Real-time hardware controllers

### Technical Value

This project demonstrates:

- FSM-based control design
- RTL coding using SystemVerilog
- Hardware timing using counters
- Testbench-based verification
- Waveform analysis
- FPGA synthesis-ready design

### Business Value

A smart traffic control system can help reduce traffic congestion, improve emergency vehicle response, increase pedestrian safety, and support smart city automation.

---

## 🛠️ Tech Stack

| Component | Tool / Technology |
|---|---|
| HDL | SystemVerilog |
| Design Method | Finite State Machine |
| Simulation | Icarus Verilog |
| Waveform Viewer | GTKWave |
| FPGA Tool | Xilinx Vivado / Intel Quartus / Yosys |
| Target Hardware | Artix-7 / Cyclone / iCE40 FPGA |
| Documentation | Markdown |
| Version Control | Git and GitHub |

---

## 🧩 Digital Design Concepts Used

| Concept | Purpose |
|---|---|
| FPGA | Hardware platform for digital logic implementation |
| SystemVerilog | Hardware description language used for RTL design |
| FSM | Controls traffic signal states and transitions |
| Sequential Logic | Stores current state, timer, and internal flags |
| Combinational Logic | Generates next-state and output logic |
| Clock Enable | Controls when FSM updates without creating a new clock |
| Reset Signal | Initializes controller to a known safe state |
| Counter | Maintains duration of each traffic state |
| Testbench | Verifies design behavior without FPGA hardware |
| Waveform Simulation | Visual verification of signals and state transitions |

---

## 🏗️ System Architecture

```text
Clock Input
   ↓
Clock Enable / Timing Control
   ↓
FSM Controller
   ↓
State Transition Logic
   ↓
Timer Counter
   ↓
Output Decoder
   ↓
Traffic Light Signals
   ↓
Simulation Waveform / FPGA LEDs
```

---

## 📥 Inputs

| Input | Description |
|---|---|
| `clk` | Main system clock |
| `reset_n` | Active-low reset signal |
| `ce_tick` | Clock-enable tick for state update |
| `sensor_ns` | North-South vehicle sensor |
| `sensor_ew` | East-West vehicle sensor |
| `ped_request` | Pedestrian crossing request |
| `emergency` | Emergency vehicle priority input |
| `night_mode` | Enables night blinking mode |

---

## 📤 Outputs

| Output | Description |
|---|---|
| `ns_red` | North-South red signal |
| `ns_yellow` | North-South yellow signal |
| `ns_green` | North-South green signal |
| `ew_red` | East-West red signal |
| `ew_yellow` | East-West yellow signal |
| `ew_green` | East-West green signal |
| `ped_walk` | Pedestrian walk signal |
| `ped_stop` | Pedestrian stop signal |
| `current_state` | FSM state output for debugging and waveform analysis |

---

## 🔄 FSM Design

The controller uses a finite-state machine with seven states.

| State Code | State Name | Description |
|---|---|---|
| `000` | `S_NS_GREEN` | North-South green, East-West red |
| `001` | `S_NS_YELLOW` | North-South yellow, East-West red |
| `010` | `S_EW_GREEN` | East-West green, North-South red |
| `011` | `S_EW_YELLOW` | East-West yellow, North-South red |
| `100` | `S_PED_WALK` | Pedestrian walk, all vehicles red |
| `101` | `S_ALL_RED` | Emergency mode, all vehicles red |
| `110` | `S_NIGHT_BLINK` | Night mode, blinking yellow |

---

## 🧭 FSM State Diagram

```text
+----------------+
|  S_NS_GREEN    |
| NS = Green     |
| EW = Red       |
+-------+--------+
        |
        v
+----------------+
|  S_NS_YELLOW   |
| NS = Yellow    |
| EW = Red       |
+-------+--------+
        |
        v
+----------------+
|  S_EW_GREEN    |
| NS = Red       |
| EW = Green     |
+-------+--------+
        |
        v
+----------------+
|  S_EW_YELLOW   |
| NS = Red       |
| EW = Yellow    |
+-------+--------+
        |
        v
+----------------+
|  S_NS_GREEN    |
+----------------+
```

Special transitions:

```text
ped_request = 1
        ↓
S_PED_WALK

emergency = 1
        ↓
S_ALL_RED

night_mode = 1
        ↓
S_NIGHT_BLINK
```

---

## 📊 State Transition Table

| Current State | Condition | Next State |
|---|---|---|
| `S_NS_GREEN` | Timer done | `S_NS_YELLOW` |
| `S_NS_YELLOW` | Timer done | `S_EW_GREEN` |
| `S_EW_GREEN` | Timer done | `S_EW_YELLOW` |
| `S_EW_YELLOW` | Timer done and no pedestrian request | `S_NS_GREEN` |
| `S_EW_YELLOW` | Timer done and pedestrian request active | `S_PED_WALK` |
| `S_PED_WALK` | Timer done | `S_NS_GREEN` |
| Any state | Emergency active | `S_ALL_RED` |
| Any state | Night mode active | `S_NIGHT_BLINK` |

---

## 🚦 Output Table

| State | NS Red | NS Yellow | NS Green | EW Red | EW Yellow | EW Green | Ped Walk |
|---|---|---|---|---|---|---|---|
| `S_NS_GREEN` | 0 | 0 | 1 | 1 | 0 | 0 | 0 |
| `S_NS_YELLOW` | 0 | 1 | 0 | 1 | 0 | 0 | 0 |
| `S_EW_GREEN` | 1 | 0 | 0 | 0 | 0 | 1 | 0 |
| `S_EW_YELLOW` | 1 | 0 | 0 | 0 | 1 | 0 | 0 |
| `S_PED_WALK` | 1 | 0 | 0 | 1 | 0 | 0 | 1 |
| `S_ALL_RED` | 1 | 0 | 0 | 1 | 0 | 0 | 0 |
| `S_NIGHT_BLINK` | 0 | Blink | 0 | 0 | Blink | 0 | 0 |

---

## ⏱️ Timing Configuration

For simulation, small timing values are used so that waveform changes are easy to observe.

| Parameter | Simulation Value | Hardware Example |
|---|---:|---:|
| `GREEN_TIME` | 5 ticks | 10 seconds |
| `YELLOW_TIME` | 2 ticks | 3 seconds |
| `PED_TIME` | 4 ticks | 7 seconds |
| `ALL_RED_TIME` | 2 ticks | 2 seconds |

---

## 📁 Folder Structure

```text
FPGA-Based_Traffic_Light_Controller/
│
├── rtl/
│   └── traffic_light_controller.sv
│
├── tb/
│   └── tb_traffic_light_controller.sv
│
├── constraints/
│   └── basys3_example.xdc
│
├── simulation/
│   └── run_icarus.sh
│
├── waveforms/
│   └── traffic_light.vcd
│
├── images/
│   ├── folder_structure.png
│   ├── rtl_code.png
│   ├── testbench_code.png
│   ├── simulation_output.png
│   └── gtkwave_waveform.png
│
├── reports/
│   ├── synthesis_report.txt
│   └── timing_report.txt
│
├── docs/
│   └── project_report.md
│
├── README.md
└── .gitignore
```

---

## ⚙️ How to Run Simulation

### Step 1: Open MSYS2 UCRT64

Open **MSYS2 UCRT64** terminal.

### Step 2: Go to project folder

```bash
cd "/c/Users/ASUS/OneDrive/Desktop/Swijay Singh AI course/Swijay Singh VLSI/Project1/FPGA-Based_Traffic_Light_Controller"
```

### Step 3: Create waveform folder

```bash
mkdir -p waveforms
```

### Step 4: Compile the design

```bash
iverilog -g2012 -o traffic_light_sim rtl/traffic_light_controller.sv tb/tb_traffic_light_controller.sv
```

### Step 5: Run the simulation

```bash
vvp traffic_light_sim
```

Expected output:

```text
VCD info: dumpfile waveforms/traffic_light.vcd opened for output.
Simulation completed successfully.
```

### Step 6: Open waveform in GTKWave

```bash
gtkwave waveforms/traffic_light.vcd
```

---

## 📈 Waveform Analysis

In GTKWave, add these signals:

```text
clk
reset_n
ce_tick
current_state[2:0]
ns_red
ns_yellow
ns_green
ew_red
ew_yellow
ew_green
ped_walk
emergency
night_mode
```

Click **Zoom Fit** to view the full simulation.

Expected normal FSM sequence:

```text
000 → 001 → 010 → 011 → repeat
```

Meaning:

| State Code | Meaning |
|---|---|
| `000` | North-South Green |
| `001` | North-South Yellow |
| `010` | East-West Green |
| `011` | East-West Yellow |
| `100` | Pedestrian Walk |
| `101` | Emergency All Red |
| `110` | Night Blink |

---

## 🖼️ Screenshots

Add project screenshots inside the `images/` folder.

| Screenshot | File Name |
|---|---|
| Folder structure | `folder_structure.png` |
| RTL code | `rtl_code.png` |
| Testbench code | `testbench_code.png` |
| Simulation output | `simulation_output.png` |
| GTKWave waveform | `gtkwave_waveform.png` |
| State transition waveform | `state_transition_waveform.png` |
| Special modes waveform | `special_modes_waveform.png` |
| README preview | `readme_preview.png` |

Example Markdown format:

```markdown
![GTKWave Waveform](images/gtkwave_waveform.png)
```

---

## 🔌 FPGA Hardware Implementation

The project is FPGA-ready and can be implemented using tools such as:

- Xilinx Vivado for Artix-7 boards
- Intel Quartus for Cyclone boards
- Yosys / nextpnr for iCE40 boards

### Vivado Flow

1. Open Vivado.
2. Create a new RTL project.
3. Add RTL files from the `rtl/` folder.
4. Add constraint file from the `constraints/` folder.
5. Set the FPGA top module.
6. Run Synthesis.
7. Run Implementation.
8. Generate Bitstream.
9. Program the FPGA board.
10. Observe traffic light outputs on LEDs.

### LED Mapping Concept

| FPGA LED | Signal |
|---|---|
| LED0 | `ns_red` |
| LED1 | `ns_yellow` |
| LED2 | `ns_green` |
| LED3 | `ew_red` |
| LED4 | `ew_yellow` |
| LED5 | `ew_green` |
| LED6 | `ped_walk` |
| LED7 | `ped_stop` |

---

## ✅ If FPGA Hardware Is Not Available

This project can still be submitted as a valid VLSI/FPGA proof-of-work project using simulation.

Proof includes:

- SystemVerilog RTL code
- Testbench code
- Simulation output
- VCD waveform file
- GTKWave waveform screenshots
- FSM state table
- README documentation
- Project report

---

## 🧪 Verification Summary

The testbench verifies the following cases:

| Test Case | Expected Result |
|---|---|
| Reset test | FSM starts from `S_NS_GREEN` |
| Normal operation | State changes from NS green to EW yellow |
| Pedestrian request | FSM enters pedestrian walk state |
| Emergency input | FSM enters all-red state |
| Night mode | Yellow signals blink |

---

## 📌 Project Status

| Module | Status |
|---|---|
| RTL Design | Completed |
| Testbench | Completed |
| Functional Simulation | Completed |
| Waveform Generation | Completed |
| FPGA Constraint Planning | Added |
| FPGA Hardware Testing | Optional |
| Documentation | Completed |

---

## 🚀 Future Improvements

- Add real vehicle-density based adaptive timing
- Add seven-segment countdown timer
- Add UART debug output
- Add AXI-Lite interface
- Add formal verification
- Add multiple intersection synchronization
- Add real FPGA board demo video

---

## 🎓 Learning Outcomes

Through this project, I learned:

- How to design FSM-based digital systems
- How to write synthesizable SystemVerilog RTL
- How to create a testbench
- How to generate VCD waveform files
- How to analyze signals in GTKWave
- How traffic signal logic can be implemented using FPGA concepts
- How to prepare a GitHub-ready VLSI project

---

## 💼 Resume Description

**FPGA-Based Traffic Light Controller**  
Designed and verified a SystemVerilog-based FSM traffic light controller for a four-way intersection with pedestrian request, emergency all-red pre-emption, night blinking mode, clock-enable timing, and FPGA LED output. Developed RTL design, testbench, waveform verification, and FPGA-ready documentation using Icarus Verilog and GTKWave.

---

## 🧑‍💻 Author

**Swijay Singh**

- GitHub: `https://github.com/Swijay?tab=repositories`
- LinkedIn: `https://www.linkedin.com/in/swijay-singh-9473a928b/`

---

## 📜 License

This project is open-source and available under the MIT License.

---

## ⭐ Repository Description

```text
SystemVerilog-based FPGA Traffic Light Controller using FSM design with pedestrian request, emergency all-red mode, night blinking mode, simulation testbench, and GTKWave waveform verification.
```

---

## 🏷️ Suggested GitHub Topics

```text
verilog
systemverilog
fpga
vlsi
fsm
digital-design
traffic-light-controller
rtl-design
icarus-verilog
gtkwave
vivado
hardware-design
```
