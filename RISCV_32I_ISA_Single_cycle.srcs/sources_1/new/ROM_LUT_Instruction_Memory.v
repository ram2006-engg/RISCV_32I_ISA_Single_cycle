`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.10.2026 21:15:00
// Design Name: 
// Module Name: ROM_LUT_Instruction_Memory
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


`timescale 1ns / 1ps
module Instruction_Memory (
    input      [31:0] A,   // Address from the PC
    output reg [31:0] RD  // Instruction output
);

    always @(*) begin

        case (A[7:2])

            // PC = 0
            6'd0: RD = 32'h00500093; // addi x1, x0, 5

            // PC = 4
            6'd1: RD = 32'h00A00113; // addi x2, x0, 10

            // PC = 8
            6'd2: RD = 32'h002081B3; // add x3, x1, x2

            // PC = 12
            6'd3: RD = 32'h40110233; // sub x4, x2, x1

            // PC = 16
            6'd4: RD = 32'h0020F2B3; // and x5, x1, x2

            // PC = 20
            6'd5: RD = 32'h0020E333; // or x6, x1, x2

            // PC = 24
            6'd6: RD = 32'h00002383; // lw x7, 0(x0)

            // PC = 28
            6'd7: RD = 32'h00302023; // sw x3, 0(x0)

            // PC = 32
            6'd8: RD = 32'h00208463; // beq x1, x2, +8

            // PC = 36
            6'd9: RD = 32'h0080006F; // jal x0, +8

            // If PC reaches an unused location:
            default: RD = 32'h00000013; // nop: addi x0, x0, 0

        endcase
    end

endmodule