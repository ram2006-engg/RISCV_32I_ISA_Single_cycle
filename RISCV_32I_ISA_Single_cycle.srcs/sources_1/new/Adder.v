`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.10.2026 09:13:42
// Design Name: 
// Module Name: Adder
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


module ALU(
    input[31:0] Reg1,Reg2,
    input[2:0] ALUctrl,
    output reg [31:0] result,
    output reg zero
    );
    always @(*)begin
    case(ALUctrl)
    3'b000: result=Reg1+Reg2;//addition
    3'b001: result=Reg1-Reg2;//subtraction
    3'b010: result=Reg1&Reg2;//AND operation
    3'b011: result=Reg1|Reg2;//OR operation
    3'b100: begin result=($signed(Reg1)<$signed(Reg2))? 1: 0 ;
     end//SLT0(set less than operation)
    default : result=32'bx;//don't care
    endcase
    zero = (result==32'b0);//BEQ statement
    end
endmodule
