# Digital Stopwatch Using T Flip-Flop Counters

## Overview
This project implements a fully digital **HH:MM:SS stopwatch** using **T flip-flop–based counters**. The stopwatch counts from **00:00:00 up to 99:59:59** and demonstrates modular counter design, rollover logic, and verification using both HDL simulation and circuit-level tools.

**Demo video:**  
https://youtu.be/jHVXBCdN3l8?si=yOrOAD__d9BIR1x-

**EDA Playground simulation:**  
https://edaplayground.com/x/q9Mw

**Falstad circuit simulation:**  
https://tinyurl.com/23sd2yxk

---

## Design Description
The stopwatch is built from cascaded **MOD-10** and **MOD-6** counters implemented using T flip-flop logic. Each digit operates as an independent counter, with carry signals propagating to the next stage.

### Time Representation
- Seconds: MOD-10 (ones) + MOD-6 (tens)
- Minutes: MOD-10 (ones) + MOD-6 (tens)
- Hours: MOD-10 (ones) + MOD-10 (tens)

This modular approach avoids large monolithic counters and simplifies rollover and verification.

---

## Architecture
The counters are connected in a carry chain:
Seconds Ones → Seconds Tens → Minutes Ones → Minutes Tens → Hours Ones → Hours Tens


A global clock drives the lowest-order counter, and rollover conditions generate carry events for higher-order digits. The stopwatch includes:
- Asynchronous reset
- Run/pause control
- Saturation at 99:59:59

---

## Verification

### VHDL Simulation
The design was simulated using a dedicated testbench to verify:
- Correct counting behavior
- Proper rollover at digit boundaries
- Reset and run control functionality

Simulation was performed on **EDA Playground**, with waveform inspection confirming correct operation.

### Circuit-Level Simulation
A gate- and flip-flop–level implementation was also constructed in **Falstad** to visually confirm carry propagation and timing behavior.

---

## Files
- `design.vhd`  
  Main stopwatch design (RTL logic for all counters and rollover behavior)

- `testbench.vhd`  
  Simulation testbench providing clock, reset, and run stimuli

- `Stopwatch_Design.pdf`  
  Full technical report describing theory, architecture, and implementation

- `Stopwatch_presentation.pdf`  
  Presentation slides summarizing the project and results

---

## Skills Demonstrated
- VHDL / RTL design  
- T flip-flop–based sequential logic  
- Modular counter and rollover design  
- Clocked digital systems  
- Simulation and waveform-based verification  
- System-level digital architecture  

---

## Author
Ahmed Elag  

*This project was originally completed as part of a university course and is shared for educational and portfolio purposes.*
