`timescale 1ns / 1ps

module control_unit_tb;

    reg  [6:0] op;
    reg        zero;
    reg  [2:0] func3;
    reg  [6:0] func7;

    wire       pc_src;
    wire       regwrite;
    wire [1:0] Imm_Src;
    wire [2:0] ALU_ctrl;
    wire       ALU_Src;
    wire [1:0] Result_Src;
    wire       memwrite;

    control_unit DUT (
        .op         (op),
        .zero       (zero),
        .func3      (func3),
        .func7      (func7),
        .pc_src     (pc_src),
        .regwrite   (regwrite),
        .Imm_Src    (Imm_Src),
        .ALU_ctrl   (ALU_ctrl),
        .ALU_Src    (ALU_Src),
        .Result_Src (Result_Src),
        .memwrite   (memwrite)
    );

    initial begin
        // Initialize all inputs
        op    = 7'b0110011; // R-type
        zero  = 1'b0;
        func3 = 3'b000;
        func7 = 7'b0000000;

        #1;
        $display("ADD:  ALU_ctrl=%b regwrite=%b", ALU_ctrl, regwrite);
        // Expected: 000, 1

        #5;
        func7 = 7'b0100000;
        #1;
        $display("SUB:  ALU_ctrl=%b regwrite=%b", ALU_ctrl, regwrite);
        // Expected: 001, 1

        #5;
        func7 = 7'b0000000;
        func3 = 3'b111;
        #1;
        $display("AND:  ALU_ctrl=%b regwrite=%b", ALU_ctrl, regwrite);
        // Expected: 010, 1

        #5;
        func3 = 3'b110;
        #1;
        $display("OR:   ALU_ctrl=%b regwrite=%b", ALU_ctrl, regwrite);
        // Expected: 011, 1

        #5;
        func3 = 3'b010;
        #1;
        $display("SLT:  ALU_ctrl=%b regwrite=%b", ALU_ctrl, regwrite);
        // Expected: 100, 1

        // From here onward, this control unit decides using op.
        // func3 and func7 remain connected but are not used
        // by these opcode branches.

        #5;
        op = 7'b0000011; // LW
        #1;
        $display("LW:   Imm_Src=%b ALU_ctrl=%b ALU_Src=%b Result_Src=%b regwrite=%b memwrite=%b",
                 Imm_Src, ALU_ctrl, ALU_Src, Result_Src, regwrite, memwrite);
        // Expected: 00, 000, 1, 01, 1, 0

        #5;
        op = 7'b0010011; // ADDI
        #1;
        $display("ADDI: Imm_Src=%b ALU_ctrl=%b ALU_Src=%b Result_Src=%b regwrite=%b",
                 Imm_Src, ALU_ctrl, ALU_Src, Result_Src, regwrite);
        // Expected: 00, 000, 1, 00, 1

        #5;
        op = 7'b0100011; // SW
        #1;
        $display("SW:   Imm_Src=%b ALU_ctrl=%b ALU_Src=%b memwrite=%b regwrite=%b",
                 Imm_Src, ALU_ctrl, ALU_Src, memwrite, regwrite);
        // Expected: 01, 000, 1, 1, 0

        #5;
        op   = 7'b1100011; // BEQ
        zero = 1'b0;
        #1;
        $display("BEQ not taken: zero=%b pc_src=%b ALU_ctrl=%b",
                 zero, pc_src, ALU_ctrl);
        // Expected: 0, 0, 001

        #5;
        zero = 1'b1;
        #1;
        $display("BEQ taken:     zero=%b pc_src=%b ALU_ctrl=%b",
                 zero, pc_src, ALU_ctrl);
        // Expected: 1, 1, 001

        #5;
        op   = 7'b1101111; // JAL
        zero = 1'b0;
        #1;
        $display("JAL:  pc_src=%b Imm_Src=%b Result_Src=%b regwrite=%b",
                 pc_src, Imm_Src, Result_Src, regwrite);
        // Expected: 1, 11, 10, 1

    end

endmodule