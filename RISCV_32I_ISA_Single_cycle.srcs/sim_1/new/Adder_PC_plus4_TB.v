`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.10.2026 06:35:34
// Design Name: 
// Module Name: Adder_PC_plus4_TB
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


module Adder_PC_plus4_TB;
reg [31:0]pc;
wire [31:0]pc_plus4;
Adder_PC_plus4 DUT(
.pc_in(pc),
.pc_plus4(pc_plus4));
initial begin
#5;
pc=32'h12345678;
#1;
$display("%h",pc_plus4);
#10;
pc=32'h34527634;
#1;
$display("%h",pc_plus4);
$finish;
end 
endmodule
