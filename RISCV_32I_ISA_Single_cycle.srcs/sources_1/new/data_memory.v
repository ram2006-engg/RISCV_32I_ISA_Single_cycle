`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.12.2026 18:43:37
// Design Name: 
// Module Name: data_memory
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


module data_memory(
input clk,WE,//clock and write enable
input [31:0]A,//input
input [31:0]WD,//write data
output [31:0]RD// read data output
    );
    reg [31:0]mem[63:0];// memeory of 64 register each 32 bit wide
    assign RD = mem[A[31:2]];// this is to fetch the data form the memory and load it intot the register here the memory is addressed in  bytes
    always @(posedge clk)begin 
    if(WE==1)
        mem[A[31:2]]<=WD;
        end
endmodule
