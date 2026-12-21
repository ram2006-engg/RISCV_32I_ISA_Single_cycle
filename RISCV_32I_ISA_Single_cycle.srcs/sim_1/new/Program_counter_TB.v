`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.10.2026 06:28:51
// Design Name: 
// Module Name: Program_counter_TB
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

module Program_counter_TB;

    reg         clk;
    reg         reset;
    reg  [31:0] Imm_Ext;
    reg         pc_src;

    wire [31:0] pc_current;
    wire [31:0] pc_plus4;
    wire [31:0] pc_target;
    wire [31:0] pc_next;

    Program_counter DUT (
        .clk        (clk),
        .reset      (reset),
        .Imm_Ext    (Imm_Ext),
        .pc_src     (pc_src),
        .pc_current (pc_current),
        .pc_plus4   (pc_plus4),
        .pc_target  (pc_target),
        .pc_next    (pc_next)
    );

    // Generate a clock with a 10 ns period
    initial begin
        clk = 1'b0;
    end

    always #5 clk = ~clk;

    initial begin
        // Initial input values
        reset   = 1'b1;
        pc_src  = 1'b0;
        Imm_Ext = 32'b0;

        // First rising edge resets PC to zero
        @(posedge clk);
        #1;
        $display("After reset: pc_current = %h", pc_current);

        // Release reset
        reset = 1'b0;

        /*
         * Move PC from 0 to 0x12345678.
         * PC target = 0 + 0x12345678.
         */
        Imm_Ext = 32'h12345678;
        pc_src  = 1'b1;

        @(posedge clk);
        #1;
        $display("pc_current = %h, expected = 12345678",
                 pc_current);

        /*
         * Current PC = 0x12345678
         * Immediate  = 0x23456789
         * PC target  = 0x3579BE01
         */
        Imm_Ext = 32'h23456789;
        pc_src  = 1'b1;

        #1;
        $display("Before clock: pc_target = %h, pc_next = %h",
                 pc_target, pc_next);

        @(posedge clk);
        #1;
        $display("After clock: pc_current = %h, expected = 3579BE01",
                 pc_current);

        #5;
        $finish;
    end

endmodule