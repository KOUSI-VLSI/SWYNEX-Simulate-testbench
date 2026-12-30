# SWYNEX-Simulate-testbench
Completed SWYNEX VLSI Design Internship Task 03 – Simulate Testbench. Implemented Verilog testbench, executed simulations using Icarus Verilog, generated GTKWave waveform evidence, and validated seven test cases including normal operation, unknown inputs, and invalid input handling.

SWYNEX VLSI Internship - Task 03
Simulate Testbench
Objective
Simulate the digital controller and compare expected and observed outputs.
Design
out = (~reset) & enable & input_a & input_b
Tools
VS Code
Icarus Verilog
GTKWave
Simulation Commands
iverilog -o simulation/controller.vvp rtl/controller.v testbench/controller_tb.v
vvp simulation/controller.vvp
gtkwave simulation/controller.vcd
Validation
Six simulation cases executed.
All six observed outputs matched their expected results.
Limitations
Unknown input X was tested using Verilog four-state simulation.
Invalid binary values require separate input validation.
Conclusion
The digital controller passed the six implemented simulation cases.
