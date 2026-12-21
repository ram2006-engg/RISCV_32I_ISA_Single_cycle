`timescale 1ns/1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.10.2026 03:20:25
// Design Name: 
// Module Name: Next_PC_multiplexer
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


module Next_PC_multiplexer(
input [31:0]pc_target,
input [31:0]pc_plus4,
input pc_src,
output [31:0]pc_next
);
assign pc_next=pc_src?pc_target:pc_plus4;
endmodule
