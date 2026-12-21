
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.10.2026 22:40:12
// Design Name: 
// Module Name: Imm_Extend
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

module Imm_extend_tb;

    reg  [31:0] instruction;
    reg  [1:0]  Immsrc;
    wire [31:0] Imm_Ext;

    Imm_extend DUT (
        .instruction (instruction[31:7]),
        .Immsrc      (Immsrc),
        .Imm_Ext     (Imm_Ext)
    );

    initial begin

        // Initial values
        instruction = 32'b0;
        Immsrc      = 2'b00;

        #5;

        // -----------------------------------------
        // I-type: immediate = +15
        // -----------------------------------------

        instruction = 32'b0;
        instruction[31:20] = 12'd15;
        Immsrc = 2'b00;

        #5;

        $display(
            "I-type: Imm_Ext=%h, expected=0000000F",
            Imm_Ext
        );

        // -----------------------------------------
        // I-type: immediate = -1
        // -----------------------------------------

        instruction = 32'b0;
        instruction[31:20] = 12'hFFF;
        Immsrc = 2'b00;

        #5;

        $display(
            "I-type negative: Imm_Ext=%h, expected=FFFFFFFF",
            Imm_Ext
        );

        // -----------------------------------------
        // S-type: immediate = +12
        // -----------------------------------------

        instruction = 32'b0;

        // Immediate[11:5]
        instruction[31:25] = 7'b0000000;

        // Immediate[4:0]
        instruction[11:7] = 5'b01100;

        Immsrc = 2'b01;

        #5;

        $display(
            "S-type: Imm_Ext=%h, expected=0000000C",
            Imm_Ext
        );

        // -----------------------------------------
        // B-type: immediate = +8
        // -----------------------------------------

        instruction = 32'b0;

        instruction[31]    = 1'b0;
        instruction[7]     = 1'b0;
        instruction[30:25] = 6'b000000;
        instruction[11:8]  = 4'b0100;

        Immsrc = 2'b10;

        #5;

        $display(
            "B-type: Imm_Ext=%h, expected=00000008",
            Imm_Ext
        );

        // -----------------------------------------
        // J-type: immediate = +16
        // -----------------------------------------

        instruction = 32'b0;

        instruction[31]    = 1'b0;
        instruction[19:12] = 8'b00000000;
        instruction[20]    = 1'b0;
        instruction[30:21] = 10'd8;

        Immsrc = 2'b11;

        #5;

        $display(
            "J-type: Imm_Ext=%h, expected=00000010",
            Imm_Ext
        );

        $finish;
    end

endmodule
