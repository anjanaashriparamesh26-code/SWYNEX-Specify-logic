# SWYNEX Task 1: Specify logic (simulated digital controller)

## Truth table
Priority: reset, then enable, then inputs. X = don't care. y updates on the rising clock edge.

| reset | enable | input_a | input_b | y (next) |
|:-:|:-:|:-:|:-:|:-:|
| 1 | X | X | X | 0 |
| 0 | 0 | X | X | 0 |
| 0 | 1 | 0 | X | 0 |
| 0 | 1 | 1 | 0 | 0 |
| 0 | 1 | 1 | 1 | 1 |

Equation: y(next) = ~reset & enable & input_a & input_b

## Assumptions and decisions
The supplied data has no clock column, so these are my design choices:
- Single clock, rising edge, 10 ns period in simulation
- Reset is synchronous and active-high
- Inputs change on the falling edge, so they are stable at the rising edge
- y is unknown before the first rising edge
- Inputs must be 0 or 1; empty or other values are rejected, never silently replaced

## Files and workflow
practice-data.csv (input) -> truth table -> controller.v -> tb_controller.v (simulation)
check.py is a Python reference model; validation.csv records three test cases.

## How to reproduce
1. `python3 check.py`
2. `iverilog -o sim controller.v tb_controller.v && vvp sim`

## Simulation result
Icarus Verilog on EDA Playground: T1-T16 and S01-S03 passed, errors=0 (see simulation_log.txt).

## Limitations
- Simulation only; not synthesised or tested on hardware
- Data is fictional practice data
- Verilog cannot detect an empty CSV field; a missing signal is modelled as x
- Metastability and timing constraints are not considered
