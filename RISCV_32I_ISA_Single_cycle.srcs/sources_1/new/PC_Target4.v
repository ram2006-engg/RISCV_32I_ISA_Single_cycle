`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.10.2026 19:54:32
// Design Name: 
// Module Name: PC_Target4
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

//this is for jump and branch statement
module PC_Target4(
input [31:0]pc,
input [31:0]Imm_Ext,
output [31:0]pc_out
);
assign pc_out=pc+Imm_Ext;
endmodule
