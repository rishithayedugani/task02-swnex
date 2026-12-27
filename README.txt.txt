VLSI DESIGN INTERNSHIP - TASK 02
Project: Digital Controller

1. Project Description
This project implements a simple digital controller using Verilog HDL.

2. Inputs
- reset
- enable
- input_a
- input_b

3. Output
- expected_output

4. Logic
The output becomes 1 only when:
- reset = 0
- enable = 1
- input_a = 1
- input_b = 1

Otherwise, the output is 0.

5. Tool Used
Xilinx Vivado

6. Language
Verilog HDL

7. Validation
The design was tested using a Verilog testbench with different input conditions.

8. Limitations
This is a basic combinational logic design for learning and simulation.