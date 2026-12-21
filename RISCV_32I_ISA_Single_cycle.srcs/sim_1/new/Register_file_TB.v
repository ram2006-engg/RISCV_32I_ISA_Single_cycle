
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.10.2026 11:43:34
// Design Name: 
// Module Name: Register_file_TB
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
module Register_file_TB;
    reg [4:0]A1;
    reg [4:0]A2;
    reg [4:0]A3;
    reg [31:0]WD3;
    reg reg_sel;
    reg clk;
    wire [31:0]RD1;
    wire [31:0]RD2;
    Register_file DUT(.A1(A1),.A2(A2),.A3(A3),.WD3(WD3),.reg_sel(reg_sel),.clk(clk),.RD1(RD1),.RD2(RD2));
   always #5 clk=~clk;
   initial begin 
   clk=0;
   reg_sel=0;
   A1=5'b0;
   A2=5'b0;
   A3=5'b0;
   WD3=32'b0;
   @(negedge clk)begin 
   reg_sel=1;
   WD3=32'b01;
   A3=5'b01;
   end 
   A1=5'b01;
   A2=5'b01;
   @(posedge clk)
   #1
   $display("WD3=%b,A3=%b",WD3,A3);
   if(RD1==5'b01 && RD2==5'b01)
   $display("the resiter address is initialized correctly");
   @(negedge clk)begin 
   reg_sel=0;
   WD3=32'b11;
   A3=5'b11;
   end 
   A1=5'b11;
   A2=5'b11;
   @(posedge clk)
   #1
   $display("WD3=%b,A3=%b",WD3,A3);
   if(RD1==5'b11 && RD2==5'b11)
   $display("the register adress is intialzed correclty even if the write was unsuccessfull");
   $finish;
   end   
endmodule

