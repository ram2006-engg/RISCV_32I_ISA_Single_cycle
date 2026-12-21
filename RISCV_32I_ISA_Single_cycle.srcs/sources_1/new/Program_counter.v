`timescale 1ns / 1ps
module Program_counter (
    input             clk,
    input             reset,
    input             pc_src,
    input      [31:0] Imm_Ext,

    output reg [31:0] pc_current,
    output     [31:0] pc_plus4,
    output     [31:0] pc_target,
    output reg [31:0] pc_next
);
    // Combinational adders
    assign pc_plus4  = pc_current + 32'd4;
    assign pc_target = pc_current + Imm_Ext;

    // Combinational multiplexer
    always @(*) begin
        case (pc_src)
            1'b0: pc_next = pc_plus4;
            1'b1: pc_next = pc_target;
            default: pc_next = 32'bx;
        endcase
    end

    // Sequential PC register
    always @(posedge clk) begin
        if (reset == 1'b1)
            pc_current <= 32'b0;
        else
            pc_current <= pc_next;
    end

endmodule