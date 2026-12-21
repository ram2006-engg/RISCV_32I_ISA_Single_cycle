`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.12.2026 09:03:00
// Design Name: 
// Module Name: Result_Src_Tb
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


module Result_Src_Tb;
reg [31:0] ALUresult;
reg [31:0] readdata;
reg [1:0]  ResultSrc;
reg [31:0] pc_plus_4;
wire [31:0] Result;
Result_Src DUT(.ALUresult(ALUresult), .readdata(readdata), .ResultSrc(ResultSrc), .pc_plus_4(pc_plus_4), .Result(Result));
initial begin 
#5;
ResultSrc=2'b00; ALUresult=32'h12345678;
#1;
$display("%h", Result);
#5;
ResultSrc=2'b01; readdata=32'h45374584;
#1;
$display("%h", Result);
#5;
ResultSrc=2'b10; pc_plus_4=32'h35862746;
#1;
$display("%h",Result);
#5;
ResultSrc=2'b11; ALUresult=32'h12345678;
#1;
$display("%h",Result);
end
endmodule
