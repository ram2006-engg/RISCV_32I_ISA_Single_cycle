`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.12.2026 22:34:20
// Design Name: 
// Module Name: data_memory_tb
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


module data_memory_tb;
reg clk;
reg WE;
reg [31:0]A;
reg [31:0]WD;
wire [31:0]RD;
data_memory tb(.clk(clk), .WE(WE), .A(A), .WD(WD), .RD(RD));
initial clk=1'b0;
always #5 clk=~clk;//period of the clock is 10ns
initial begin
A=32'd0;
WD=32'h0;
WE=1'b0;
@(negedge clk);
A=32'd4;
WD=32'h45679856;
WE=1'b1;
@(posedge clk);
#1;
$display("A=%h, WD=%h, WE=%h, RD=%h", A,WD,WE,RD);
@(negedge clk);
A=32'd4;
WD=32'h44675856;
WE=1'b0;
@(posedge clk);
#1;
$display("A=%h, WD=%h, WE=%h, RD=%h", A,WD,WE,RD);
end
endmodule
