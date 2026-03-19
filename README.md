# Traffic Light FSM in Verilog

This project implements a 3-color traffic light controller using a Finite State Machine (FSM) in Verilog.

## Features

- Red → Green → Yellow cycle
- Asynchronous reset
- FSM-based design

## Files

- `src/traffic_light.v` : Verilog module for traffic light FSM
- `tb/traffic_light_tb.v` : Testbench for simulation
- `.gitignore` : Ignored files

## Simulation

Run the testbench in any Verilog simulator (Icarus Verilog, Vivado, ModelSim):

```bash
iverilog -o traffic_tb tb/traffic_light_tb.v src/traffic_light.v
vvp traffic_tb