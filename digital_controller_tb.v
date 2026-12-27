`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.12.2026 16:45:58
// Design Name: 
// Module Name: digital_controller_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////




`timescale 1ns / 1ps

module digital_controller_tb;

reg reset;
reg enable;
reg input_a;
reg input_b;
wire expected_output;

digital_controller uut (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .expected_output(expected_output)
);

initial begin

    // Test 1: Normal operation
    reset = 0;
    enable = 1;
    input_a = 1;
    input_b = 1;
    #10;
    $display("Test 1: Expected = 1, Observed = %b", expected_output);

    // Test 2: Reset active
    reset = 1;
    enable = 1;
    input_a = 1;
    input_b = 1;
    #10;
    $display("Test 2: Expected = 0, Observed = %b", expected_output);

    // Test 3: Enable disabled
    reset = 0;
    enable = 0;
    input_a = 1;
    input_b = 1;
    #10;
    $display("Test 3: Expected = 0, Observed = %b", expected_output);

    // Test 4: Input A disabled
    reset = 0;
    enable = 1;
    input_a = 0;
    input_b = 1;
    #10;
    $display("Test 4: Expected = 0, Observed = %b", expected_output);

    // Test 5: Input B disabled
    reset = 0;
    enable = 1;
    input_a = 1;
    input_b = 0;
    #10;
    $display("Test 5: Expected = 0, Observed = %b", expected_output);

    $finish;

end

endmodule


