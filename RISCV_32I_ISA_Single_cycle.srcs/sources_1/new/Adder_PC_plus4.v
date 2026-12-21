`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.10.2026 06:28:51
// Design Name: 
// Module Name: Adder_PC_plus4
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


module Adder_PC_plus4(
input [31:0]pc_in,
output [31:0]pc_plus4
    );
    assign pc_plus4=pc_in+32'h4;
endmodule
