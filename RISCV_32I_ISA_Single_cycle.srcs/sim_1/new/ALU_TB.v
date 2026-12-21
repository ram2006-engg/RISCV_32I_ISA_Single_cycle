`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.10.2026 21:31:03
// Design Name: 
// Module Name: ALU_TB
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

module ALU_TB;

    reg  [31:0] A;
    reg  [31:0] B;
    reg  [2:0]  ctrl;

    wire [31:0] result;
    wire        zero;

    ALU DUT (
        .Reg1    (A),
        .Reg2    (B),
        .ALUctrl (ctrl),
        .result  (result),
        .zero    (zero)
    );

    initial begin

        $monitor(
            "Time=%0t A=%0d B=%0d ctrl=%b result=%0d zero=%b",
            $time, A, B, ctrl, result, zero
        );

        // ADD: 1 + 2 = 3
        A    = 32'd1;
        B    = 32'd2;
        ctrl = 3'b000;

        #10;

        // SUB: 3 - 1 = 2
        A    = 32'd3;
        B    = 32'd1;
        ctrl = 3'b001;

        #10;

        // AND: 3 & 3 = 3
        A    = 32'd3;
        B    = 32'd3;
        ctrl = 3'b010;

        #10;

        // OR: 2 | 1 = 3
        A    = 32'd2;
        B    = 32'd1;
        ctrl = 3'b011;

        #10;

        // Signed SLT: 1 < 3, therefore result = 1
        A    = 32'd1;
        B    = 32'd3;
        ctrl = 3'b100;

        #10;

        // BEQ check using subtraction: 5 - 5 = 0
        A    = 32'd5;
        B    = 32'd5;
        ctrl = 3'b001;

        #10;

        $finish;
    end

endmodule


