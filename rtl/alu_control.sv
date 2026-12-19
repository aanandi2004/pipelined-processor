module alu_control(
    input  logic [6:0] funct7,
    input  logic [2:0] funct3,
    input  logic [1:0] ALUOp,
    output logic [3:0] alu_ctrl_out
);

always_comb begin

    alu_ctrl_out = 4'b0000;

    case (ALUOp)

        // LOAD / STORE: ADD
        2'b00: begin
            alu_ctrl_out = 4'b0000;
        end

        // BRANCH OPERATIONS
        2'b01: begin
            case (funct3)

                3'b000: alu_ctrl_out = 4'b1010; // BEQ
                3'b001: alu_ctrl_out = 4'b1011; // BNE
                3'b100: alu_ctrl_out = 4'b1100; // BLT
                3'b101: alu_ctrl_out = 4'b1101; // BGE
                3'b110: alu_ctrl_out = 4'b1110; // BLTU
                3'b111: alu_ctrl_out = 4'b1111; // BGEU

                default: alu_ctrl_out = 4'b0000;

            endcase
        end

        // R-TYPE OPERATIONS
        2'b10: begin
            case (funct3)

                3'b000: begin
                    if (funct7 == 7'b0100000)
                        alu_ctrl_out = 4'b0001; // SUB
                    else
                        alu_ctrl_out = 4'b0000; // ADD
                end

                3'b001: alu_ctrl_out = 4'b0101; // SLL
                3'b010: alu_ctrl_out = 4'b1000; // SLT
                3'b011: alu_ctrl_out = 4'b1001; // SLTU
                3'b100: alu_ctrl_out = 4'b0010; // XOR

                3'b101: begin
                    if (funct7 == 7'b0100000)
                        alu_ctrl_out = 4'b0111; // SRA
                    else
                        alu_ctrl_out = 4'b0110; // SRL
                end

                3'b110: alu_ctrl_out = 4'b0100; // OR
                3'b111: alu_ctrl_out = 4'b0011; // AND

                default: alu_ctrl_out = 4'b0000;

            endcase
        end

        // I-TYPE IMMEDIATE OPERATIONS
        2'b11: begin
            case (funct3)

                3'b000: alu_ctrl_out = 4'b0000; // ADDI
                3'b001: alu_ctrl_out = 4'b0101; // SLLI
                3'b010: alu_ctrl_out = 4'b1000; // SLTI
                3'b011: alu_ctrl_out = 4'b1001; // SLTIU
                3'b100: alu_ctrl_out = 4'b0010; // XORI

                3'b101: begin
                    if (funct7 == 7'b0100000)
                        alu_ctrl_out = 4'b0111; // SRAI
                    else
                        alu_ctrl_out = 4'b0110; // SRLI
                end

                3'b110: alu_ctrl_out = 4'b0100; // ORI
                3'b111: alu_ctrl_out = 4'b0011; // ANDI

                default: alu_ctrl_out = 4'b0000;

            endcase
        end

        default: alu_ctrl_out = 4'b0000;

    endcase

end

endmodule
