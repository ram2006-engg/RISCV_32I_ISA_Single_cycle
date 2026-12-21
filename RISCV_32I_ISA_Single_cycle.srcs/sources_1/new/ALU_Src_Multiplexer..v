
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.10.2026 21:34:41
// Design Name: 
// Module Name: ALU_Src_Multiplexer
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
module ALU_Src_Multiplexer(
input [31:0]RD2,
input [31:0]Imm_Ext,
input ALU_Src,
output [31:0]Src_B
);
assign Src_B=ALU_Src?Imm_Ext:RD2;
endmodule
