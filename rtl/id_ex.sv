
module id_ex(
    input logic clk, rst, flush,

    input logic [31:0] pc_in,
    input logic [31:0] read_data_1,
    input logic [31:0] read_data_2,
    input logic [31:0] imm_gen_in,
    input logic [31:0] instruction_in,

    input logic Branch_in,
    input logic MemRead_in,
    input logic MemtoReg_in,
    input logic MemWrite_in,
    input logic ALUSrc_in,
    input logic RegWrite_in,

    input logic [1:0] ALUOp_in,
    input logic [3:0] alu_ctrl_in,

    output logic [31:0] pc_out,
    output logic [31:0] read_data_1_out,
    output logic [31:0] read_data_2_out,
    output logic [31:0] imm_gen_out,
    output logic [31:0] instruction_out,

    output logic Branch_out,
    output logic MemRead_out,
    output logic MemtoReg_out,
    output logic MemWrite_out,
    output logic ALUSrc_out,
    output logic RegWrite_out,

    output logic [1:0] ALUOp_out,
    output logic [3:0] alu_ctrl_out
);

always_ff @(posedge clk) begin

    if (!rst || flush) begin
        pc_out <= 0;
        read_data_1_out <= 0;
        read_data_2_out <= 0;
        imm_gen_out <= 0;
        instruction_out <= 0;

        Branch_out <= 0;
        MemRead_out <= 0;
        MemtoReg_out <= 0;
        MemWrite_out <= 0;
        ALUSrc_out <= 0;
        RegWrite_out <= 0;

        ALUOp_out <= 0;
        alu_ctrl_out <= 0;
    end

    else begin
        pc_out <= pc_in;
        read_data_1_out <= read_data_1;
        read_data_2_out <= read_data_2;
        imm_gen_out <= imm_gen_in;
        instruction_out <= instruction_in;

        Branch_out <= Branch_in;
        MemRead_out <= MemRead_in;
        MemtoReg_out <= MemtoReg_in;
        MemWrite_out <= MemWrite_in;
        ALUSrc_out <= ALUSrc_in;
        RegWrite_out <= RegWrite_in;

        ALUOp_out <= ALUOp_in;
        alu_ctrl_out <= alu_ctrl_in;
    end

end

endmodule
