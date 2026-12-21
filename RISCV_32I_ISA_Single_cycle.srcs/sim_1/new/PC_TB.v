`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.10.2026 09:29:16
// Design Name: 
// Module Name: PC_TB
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

`timescale 1ns/1ps
module PC_TB;
    reg clk ;
    reg reset;
    reg [31:0]pc_next;
    wire [31:0]pc;
    PC DUT(
    .clk(clk),
    .reset(reset),
    .pc_next(pc_next),
    .pc(pc)
    );
   always #5 clk= ~clk;//clock period of 10ns
   initial begin
   //inital values
   clk=0;
   reset=1;
   pc_next=32'hAAAAAAAA;
   @(negedge clk)
   reset=0;
   pc_next=32'b01;
   @(posedge clk)
   #1
    if(pc==32'b01)
    $display("PASS");
    else
    $display("FAIL");
   @(negedge  clk)
   reset=1;
   @(posedge  clk)
   #1
    if(pc==32'b0)
    $display("PASS");
    else
    $display("FAIL");
   end  
endmodule
