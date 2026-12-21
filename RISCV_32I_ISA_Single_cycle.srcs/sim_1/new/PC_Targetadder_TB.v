`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.10.2026 21:45:22
// Design Name: 
// Module Name: PC_Targetadder_TB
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


module PC_Target4_TB;
reg [31:0]pc;
reg [31:0]Imm_Ext;
wire [31:0]pc_out;
PC_Target4 DUT(.pc(pc),.Imm_Ext(Imm_Ext),.pc_out(pc_out));
initial begin 
#5;
pc=32'h12345678;Imm_Ext=32'h23675434;
#1;
$display("%h",pc_out);
#5;
pc=32'h12345758;Imm_Ext=32'h67675434;
#1;
$display("%h",pc_out);
$finish;
end
endmodule
