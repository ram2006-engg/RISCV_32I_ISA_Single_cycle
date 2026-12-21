`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 18.12.2026 16:01:30
// Design Name: 
// Module Name: ALU_Src_Tb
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


module ALU_Src_Tb;
reg [31:0]RD2;
reg [31:0]Imm_Ext;
reg ALU_Src;
wire [31:0]Src_B;
ALU_Src_Multiplexer DUT(.RD2(RD2), .Imm_Ext(Imm_Ext), .ALU_Src(ALU_Src), .Src_B(Src_B));
initial begin 
ALU_Src=1'b0;
RD2=31'h0;
Imm_Ext=31'h0;
#5;
RD2=32'h12347856;
Imm_Ext=32'h45174389;
#1;
$display("ALU_Src=%b, RD2=%h, Imm_Ext=%h, Src_B=%h", ALU_Src,RD2,Imm_Ext,Src_B);
#5;
ALU_Src=1'b1;
RD2=32'h12347856;
Imm_Ext=32'h45174389;
#1;
$display("ALU_Src=%b, RD2=%h, Imm_Ext=%h, Src_B=%h", ALU_Src,RD2,Imm_Ext,Src_B);
$finish;
end 
endmodule
