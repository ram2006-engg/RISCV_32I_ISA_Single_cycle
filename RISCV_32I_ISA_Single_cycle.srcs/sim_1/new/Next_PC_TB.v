`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.10.2026 03:41:51
// Design Name: 
// Module Name: Next_PC_TB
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


module Next_PC_TB;
reg pc_src;
reg [31:0]pc_target;
reg [31:0]pc_plus4;
wire [31:0]pc_next;
    Next_PC_multiplexer DUT(
    .pc_target(pc_target),.pc_plus4(pc_plus4),.pc_src(pc_src),.pc_next(pc_next)
    );
initial begin 
#5
pc_src=1'b1;pc_target=32'h12345678;pc_plus4=32'h28536186;
#1
$display("%h",pc_next);
#10
pc_src=1'b0;pc_target=32'h12390378;pc_plus4=32'h28265186;
#1
$display("%h",pc_next);
#5
$finish;
end 
endmodule
