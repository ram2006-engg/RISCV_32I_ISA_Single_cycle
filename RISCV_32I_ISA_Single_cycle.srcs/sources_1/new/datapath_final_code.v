`timescale 1ns / 1ps

module datapath_final_code (
    input clk,
    input reset
);

    // ------------------------------------------------------------
    // Connecting wires
    // ------------------------------------------------------------

    // PC and instruction fetch
    wire [31:0] pc;
    wire [31:0] pc_next;
    wire [31:0] pc_plus4;
    wire [31:0] pc_target;
    wire [31:0] instruction_code;

    // Control signals
    wire        pc_src;
    wire        regwrite;
    wire [1:0]  Imm_Src;
    wire [2:0]  ALU_ctrl;
    wire        ALU_Src;
    wire [1:0]  Result_Src;
    wire        memwrite;
    wire        zero;

    // Register file, ALU, memory, and write-back
    wire [31:0] RD1;
    wire [31:0] RD2;
    wire [31:0] Imm_Ext;
    wire [31:0] Src_B;
    wire [31:0] ALU_Result;
    wire [31:0] ReadData;
    wire [31:0] Result;

    // ------------------------------------------------------------
    // 1. PC: stores the address of the current instruction
    // ------------------------------------------------------------
    PC pc_register (
        .clk     (clk),
        .reset   (reset),
        .pc_next (pc_next),
        .pc      (pc)
    );

    // ------------------------------------------------------------
    // 2. Calculate the two possible next-PC values
    // ------------------------------------------------------------
    Adder_PC_plus4 plus4_adder (
        .pc_in  (pc),
        .pc_plus4 (pc_plus4)
    );

    PC_Target4 target_adder (
        .pc      (pc),
        .Imm_Ext (Imm_Ext),
        .pc_out  (pc_target)
    );

    Next_PC_multiplexer next_pc_mux (
        .pc_target (pc_target),
        .pc_plus4  (pc_plus4),
        .pc_src    (pc_src),
        .pc_next   (pc_next)
    );

    // ------------------------------------------------------------
    // 3. Fetch an instruction using the current PC
    // ------------------------------------------------------------
    instruction_memory imem (
        .pc               (pc),
        .instruction_code (instruction_code)
    );

    // ------------------------------------------------------------
    // 4. Decode the instruction
    // ------------------------------------------------------------
    control_unit ctrl (
        .op         (instruction_code[6:0]),
        .zero       (zero),
        .func3      (instruction_code[14:12]),
        .func7      (instruction_code[31:25]),
        .pc_src     (pc_src),
        .regwrite   (regwrite),
        .Imm_Src    (Imm_Src),
        .ALU_ctrl   (ALU_ctrl),
        .ALU_Src    (ALU_Src),
        .Result_Src (Result_Src),
        .memwrite   (memwrite)
    );

    // ------------------------------------------------------------
    // 5. Read source registers and generate immediate
    // CHECK the port names of Imm_extend against your actual file.
    // ------------------------------------------------------------
    Register_file rf (
        .A1      (instruction_code[19:15]),
        .A2      (instruction_code[24:20]),
        .A3      (instruction_code[11:7]),
        .WD3     (Result),
        .reg_sel (regwrite),
        .clk     (clk),
        .RD1     (RD1),
        .RD2     (RD2)
    );

    Imm_extend extender (
        .instruction (instruction_code[31:7]),
        .Immsrc     (Imm_Src),
        .Imm_Ext     (Imm_Ext)
    );

    // ------------------------------------------------------------
    // 6. Select the ALU's second input and execute the operation
    // CHECK the ALU's port names against your actual file.
    // ------------------------------------------------------------
    ALU_Src_Multiplexer alu_input_mux (
        .RD2     (RD2),
        .Imm_Ext (Imm_Ext),
        .ALU_Src (ALU_Src),
        .Src_B   (Src_B)
    );

    ALU alu_unit (
        .Reg1      (RD1),
        .Reg2       (Src_B),
        .ALUctrl (ALU_ctrl),
        .result  (ALU_Result),
        .zero       (zero)
    );

    // ------------------------------------------------------------
    // 7. Data memory
    //    For sw: ALU_Result is the address; RD2 is data to store.
    //    For lw: ReadData is the value retrieved.
    // ------------------------------------------------------------
    data_memory dmem (
        .clk (clk),
        .WE  (memwrite),
        .A   (ALU_Result),
        .WD  (RD2),
        .RD  (ReadData)
    );

    // ------------------------------------------------------------
    // 8. Choose what is written back into the register file
    // CHECK these port names against your actual Result_Src file.
    // ------------------------------------------------------------
    Result_Src writeback_mux (
        .ALUresult (ALU_Result),
        .readdata  (ReadData),
        .pc_plus_4   (pc_plus4),
        .ResultSrc (Result_Src),
        .Result    (Result)
    );

endmodule
