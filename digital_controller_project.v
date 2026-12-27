`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.12.2026 16:44:17
// Design Name: 
// Module Name: digital_controller_project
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



module digital_controller(
    input reset,
    input enable,
    input input_a,
    input input_b,
    output expected_output
);

assign expected_output = (~reset) & enable & input_a & input_b;

endmodule
