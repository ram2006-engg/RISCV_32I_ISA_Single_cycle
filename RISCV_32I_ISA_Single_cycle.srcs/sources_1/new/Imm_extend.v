`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.10.2026 18:44:08
// Design Name: 
// Module Name: Imm_extend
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


module Imm_extend(
input [31:7]instruction,//the lower 7 bits are for opcode
input [1:0]Immsrc,//this is identification for different instruction format
output reg[31:0] Imm_Ext 
);
always @(*)begin
case(Immsrc)
    2'b00:Imm_Ext={{21{instruction[31]}},instruction[30:21],instruction[20]};//I
    2'b01:Imm_Ext={{21{instruction[31]}},instruction[30:25],instruction[11:8],instruction[7]};//S
    2'b10:Imm_Ext={{20{instruction[31]}},instruction[7],instruction[30:25],instruction[11:8],1'b0};//B
    2'b11:Imm_Ext={{12{instruction[31]}},instruction[19:12],instruction[20],instruction[30:25],instruction[24:21],1'b0};//J
    default :Imm_Ext=32'b0;
    endcase 
    end
endmodule
