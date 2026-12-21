`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.12.2026 22:14:14
// Design Name: 
// Module Name: Result_Src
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


module Result_Src (
    input  wire [31:0] ALUresult,
    input  wire [31:0] readdata,
    input  wire [1:0]  ResultSrc,
    input  wire [31:0] pc_plus_4,
    output reg  [31:0] Result
);

    always @(*) begin
        case (ResultSrc)
            2'b00:   Result = ALUresult;
            2'b01:   Result = readdata;
            2'b10:   Result = pc_plus_4; // JAL (and JALR if sharing this mux path)
            default: Result = 32'b0;     // Prevents latch inference for 2'b11
        endcase
    end

endmodule

