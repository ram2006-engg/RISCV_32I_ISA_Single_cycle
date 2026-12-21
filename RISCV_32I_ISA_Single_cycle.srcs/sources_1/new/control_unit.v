module control_unit(
    input  [6:0] op,             
    input        zero,
    input  [2:0]func3,
    input  [6:0]func7,
    output reg   pc_src,
    output reg   regwrite,
    output reg [1:0] Imm_Src,     
    output reg [2:0] ALU_ctrl,
    output reg   ALU_Src,
    output reg   [1:0]Result_Src,     
    output reg   memwrite        
);

    always @(*) begin

        regwrite   = 1'b0;
        Imm_Src    = 2'b00;
        ALU_Src    = 1'b0;
        memwrite   = 1'b0;
        Result_Src = 2'b00;
        pc_src     = 1'b0;
        ALU_ctrl   = 3'b000;

        case(op)
            // Register type instruction
            7'b0110011: begin
                regwrite   = 1'b1;
                Imm_Src    = 2'b00;  
                ALU_Src    = 1'b0;
                memwrite   = 1'b0;
                Result_Src = 2'b00;
                pc_src     = 1'b0;
                 case({func7,func3})
                    10'b0000000_000:ALU_ctrl=3'b000;//ADD instruction.
                    10'b0100000_000:ALU_ctrl=3'b001;//SUB
                    10'b0000000_111:ALU_ctrl=3'b010;//AND 
                    10'b0000000_110:ALU_ctrl=3'b011;//OR
                    10'b0000000_010:ALU_ctrl=3'b100;//SLT 
                    default:
                    regwrite=1'b0;
                    endcase        
            end
          
            // lw word from memory
            7'b0000011: begin
                regwrite   = 1'b1;
                Imm_Src    = 2'b00;
                ALU_Src    = 1'b1;
                memwrite   = 1'b0;
                Result_Src = 2'b01;
                pc_src     = 1'b0;
                ALU_ctrl   = 3'b000;
            end
            
            // for addi instruction.
            7'b0010011: begin 
                regwrite   = 1'b1;
                Imm_Src    = 2'b00;
                ALU_Src    = 1'b1;
                memwrite   = 1'b0;
                Result_Src = 2'b00;
                pc_src     = 1'b0;
                ALU_ctrl   = 3'b000;
            end
            
            // S-type store word operation.
            7'b0100011: begin
                regwrite   = 1'b0;
                Imm_Src    = 2'b01;
                ALU_Src    = 1'b1;
                memwrite   = 1'b1;
                Result_Src = 2'b00;
                pc_src     = 1'b0;
                ALU_ctrl   = 3'b000;
            end
            
            // B-type branch instruction.
            7'b1100011: begin
                regwrite   = 1'b0;
                Imm_Src    = 2'b10;
                ALU_Src    = 1'b0;
                memwrite   = 1'b0;
                Result_Src = 2'b00;
                ALU_ctrl   = 3'b001; // Subtraction to check equality
                
                if(zero == 1'b1) begin
                    pc_src = 1'b1;
                end 
                else begin
                    pc_src = 1'b0;
                end
            end
            
            // J-type jump instruction.
            7'b1101111: begin
                regwrite   = 1'b1;
                Imm_Src    = 2'b11;
                ALU_Src    = 1'b0;
                memwrite   = 1'b0;
                Result_Src = 2'b10;   
                ALU_ctrl   = 3'b000; 
                pc_src     = 1'b1;
            end
            default: begin    
            end
        endcase  
    end 

endmodule 
