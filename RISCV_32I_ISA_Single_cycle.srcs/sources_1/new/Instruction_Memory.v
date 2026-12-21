`timescale 1ns / 1ps

module instruction_memory (
    input  wire [31:0] pc,
    output wire [31:0] instruction_code
);

    // 64 byte locations = 16 possible 32-bit instructions
    reg [7:0] memory [0:63];
    integer i;

    // Fetch a 32-bit RISC-V instruction from byte-addressed memory
    // RISC-V uses little-endian byte ordering.
    assign instruction_code = {
        memory[pc + 32'd3],
        memory[pc + 32'd2],
        memory[pc + 32'd1],
        memory[pc]
    };

    initial begin

        // Fill unused locations with NOP:
        // addi x0, x0, 0 = 0x00000013
        for (i = 0; i < 64; i = i + 4) begin
            memory[i]     = 8'h13;
            memory[i + 1] = 8'h00;
            memory[i + 2] = 8'h00;
            memory[i + 3] = 8'h00;
        end

        // PC = 0: addi x1, x0, 4
        memory[0] = 8'h93;  memory[1] = 8'h00;
        memory[2] = 8'h40;  memory[3] = 8'h00;

        // PC = 4: addi x2, x0, 3
        memory[4] = 8'h13;  memory[5] = 8'h01;
        memory[6] = 8'h30;  memory[7] = 8'h00;
        
        //add x3,x1,x2
        memory[8]  = 8'hB3;
        memory[9]  = 8'h81;
        memory[10] = 8'h20;
        memory[11] = 8'h00;
    end

endmodule