`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.10.2026 12:46:05
// Design Name: 
// Module Name: Register_file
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

module Register_file (
    input  [4:0]  A1,       // Read address 1
    input  [4:0]  A2,       // Read address 2
    input  [4:0]  A3,       // Write address
    input  [31:0] WD3,      // Write data
    input         reg_sel,  // Write enable
    input         clk,

    output reg [31:0] RD1,  // Read data from address A1
    output reg [31:0] RD2   // Read data from address A2
);

    // 32 registers, each 32 bits wide
    reg [31:0] register [31:0];

    // Synchronous write
    always @(posedge clk) begin
        if (reg_sel && (A3 != 5'd0)) begin
            register[A3] <= WD3;
        end
    end

    // Asynchronous read
    always @(*) begin
        RD1 = (A1 == 5'd0) ? 32'd0 : register[A1];
        RD2 = (A2 == 5'd0) ? 32'd0 : register[A2];
    end

endmodule