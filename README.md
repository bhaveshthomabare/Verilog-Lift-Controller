# Lift Controller using Verilog HDL

## Project overview
This project contains a simplified four-floor lift-controller design written in Verilog HDL. The controller compares the current floor with the requested floor and produces motor, direction, and brake-control outputs.

## Inputs
- `clk`: Clock input; the controller updates on the rising edge.
- `dl`: Control/enable input. When `dl` is 0, the brake output is asserted and the motor and direction outputs are deasserted.
- `cf[1:0]`: Current floor input (four encoded floor values).
- `rf[1:0]`: Requested floor input (four encoded floor values).

## Outputs
- `m`: Motor control.
- `u`: Up direction control.
- `d`: Down direction control.
- `b`: Brake control.

## Operation
When `dl` is 0, the controller sets `b=1` and sets `m`, `u`, and `d` to 0.
When enabled:
- If `cf` is less than `rf`, the motor and up-direction outputs are asserted.
- If `cf` is greater than `rf`, the motor and down-direction outputs are asserted.
- If `cf` equals `rf`, the motor and direction outputs are deasserted.

## Files
- `design.sv`: Main lift-controller module.
- `testbench.sv`: Testbench that exercises all 16 combinations of current and requested floor, as well as the disabled condition.

## Simulation
The testbench includes VCD waveform dumping. Run both files with a Verilog simulator such as Icarus Verilog, then open `lift_controller.vcd` in a waveform viewer.

## Scope and limitations
This is an educational logic-design model. It is not a complete elevator-control system and does not implement real-world safety interlocks, door sensors, position sensing, or certified hardware controls.
