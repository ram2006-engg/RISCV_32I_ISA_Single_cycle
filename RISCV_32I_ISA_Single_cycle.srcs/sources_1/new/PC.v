`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.10.2026 23:42:30
// Design Name: 
// Module Name: PC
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


module PC(
input [31:0]pc_next,
input clk,
input reset,
output reg[31:0]pc
    );
    always @(posedge clk)begin
    if(reset==1'b1)
    pc<=32'b0;
    else
    pc<=pc_next;
    end
endmodule
