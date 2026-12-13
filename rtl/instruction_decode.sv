
module instruction_decode(
    input logic clk,
    input logic rst,

    // Inputs from Instruction Fetch
    input logic [31:0] pc_in,
    input logic [31:0] instruction_in,

    // Inputs from Write Back
    input logic [31:0] instruction_wb,
    input logic [31:0] write_back_data,
    input logic RegWrite_wb,

    // Outputs to Execution Stage
    output logic [31:0] pc_out,
    output logic [31:0] read_data1_out,
    output logic [31:0] read_data2_out,
    output logic [31:0] immediate_out,
    output logic [31:0] instruction_out,

    output logic Branch_out,
    output logic MemRead_out,
    output logic MemtoReg_out,
    output logic MemWrite_out,
    output logic ALUSrc_out,
    output logic RegWrite_out,

    output logic [1:0] ALUOp_out,
    output logic [2:0] alu_ctrl_out
);

    // Internal signals
    logic [31:0] read_data1;
    logic [31:0] read_data2;
    logic [31:0] immediate;

    logic Branch;
    logic MemRead;
    logic MemtoReg;
    logic MemWrite;
    logic ALUSrc;
    logic RegWrite;

    logic [1:0] ALUOp;
    logic [2:0] alu_ctrl;

    // 1. Control Unit
    control CTRL(
        .opcode(instruction_in[6:0]),
        .Branch(Branch),
        .MemRead(MemRead),
        .MemtoReg(MemtoReg),
        .ALUOp(ALUOp),
        .MemWrite(MemWrite),
        .ALUSrc(ALUSrc),
        .RegWrite(RegWrite)
    );

    // 2. Register File
    Register_Pipeline RF(
        .clk(clk),
        .rst(rst),
        .instr_read(instruction_in),
        .instr_write(instruction_wb),
        .regwrite(RegWrite_wb),
        .write_data(write_back_data),
        .out1(read_data1),
        .out2(read_data2)
    );

    // 3. Immediate Generator
    imm_gen IMM_GEN(
        .instr(instruction_in),
        .out(immediate)
    );

    // 4. ALU Control
    alu_control ALU_CTRL(
        .funct7(instruction_in[31:25]),
        .funct3(instruction_in[14:12]),
        .ALUOp(ALUOp),
        .alu_ctrl_out(alu_ctrl)
    );

    // 5. ID/EX Pipeline Register
    id_ex IDEX(
        .clk(clk),
        .rst(rst),
        .flush(1'b0),

        .pc_in(pc_in),
        .read_data_1(read_data1),
        .read_data_2(read_data2),
        .imm_gen_in(immediate),
        .instruction_in(instruction_in),

        .Branch_in(Branch),
        .MemRead_in(MemRead),
        .MemtoReg_in(MemtoReg),
        .MemWrite_in(MemWrite),
        .ALUSrc_in(ALUSrc),
        .RegWrite_in(RegWrite),
        .ALUOp_in(ALUOp),
        .alu_ctrl_in(alu_ctrl),

        .pc_out(pc_out),
        .read_data_1_out(read_data1_out),
        .read_data_2_out(read_data2_out),
        .imm_gen_out(immediate_out),
        .instruction_out(instruction_out),

        .Branch_out(Branch_out),
        .MemRead_out(MemRead_out),
        .MemtoReg_out(MemtoReg_out),
        .MemWrite_out(MemWrite_out),
        .ALUSrc_out(ALUSrc_out),
        .RegWrite_out(RegWrite_out),
        .ALUOp_out(ALUOp_out),
        .alu_ctrl_out(alu_ctrl_out)
    );

endmodule
