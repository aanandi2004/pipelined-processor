
module pipelined_processor(
    input logic clk,
    input logic rst
);

    // =========================================
    // IF STAGE OUTPUTS
    // =========================================

    logic [31:0] pc_if_id;
    logic [31:0] instruction_if_id;

    // =========================================
    // ID STAGE OUTPUTS
    // =========================================

    logic [31:0] pc_id_ex;
    logic [31:0] read_data1_id_ex;
    logic [31:0] read_data2_id_ex;
    logic [31:0] immediate_id_ex;
    logic [31:0] instruction_id_ex;

    logic Branch_id_ex;
    logic MemRead_id_ex;
    logic MemtoReg_id_ex;
    logic MemWrite_id_ex;
    logic ALUSrc_id_ex;
    logic RegWrite_id_ex;

    logic [1:0] ALUOp_id_ex;
    logic [2:0] alu_ctrl_id_ex;

    // =========================================
    // EX STAGE OUTPUTS
    // =========================================

    logic [31:0] addr_ex_wb;
    logic [31:0] alu_result_ex_wb;
    logic [31:0] write_data_ex_wb;
    logic [31:0] instruction_ex_wb;

    logic MemRead_ex_wb;
    logic MemtoReg_ex_wb;
    logic MemWrite_ex_wb;
    logic RegWrite_ex_wb;

    // =========================================
    // WB STAGE OUTPUTS
    // =========================================

    logic [31:0] write_back_data;
    logic [31:0] instruction_wb;
    logic RegWrite_wb;

    // =========================================
    // 1. INSTRUCTION FETCH
    // =========================================

    instruction_fetch IF(
        .clk(clk),
        .rst(rst),

        .branch_target(32'b0),
        .pcsrc(1'b0),

        .pc_out(pc_if_id),
        .instruction_out(instruction_if_id)
    );

    // =========================================
    // 2. INSTRUCTION DECODE
    // =========================================

    instruction_decode ID(
        .clk(clk),
        .rst(rst),

        .pc_in(pc_if_id),
        .instruction_in(instruction_if_id),

        .instruction_wb(instruction_wb),
        .write_back_data(write_back_data),
        .RegWrite_wb(RegWrite_wb),

        .pc_out(pc_id_ex),
        .read_data1_out(read_data1_id_ex),
        .read_data2_out(read_data2_id_ex),
        .immediate_out(immediate_id_ex),
        .instruction_out(instruction_id_ex),

        .Branch_out(Branch_id_ex),
        .MemRead_out(MemRead_id_ex),
        .MemtoReg_out(MemtoReg_id_ex),
        .MemWrite_out(MemWrite_id_ex),
        .ALUSrc_out(ALUSrc_id_ex),
        .RegWrite_out(RegWrite_id_ex),

        .ALUOp_out(ALUOp_id_ex),
        .alu_ctrl_out(alu_ctrl_id_ex)
    );

    // =========================================
    // 3. EXECUTION STAGE
    // =========================================

    execution_stage EX(
        .clk(clk),
        .rst(rst),

        .pc_in(pc_id_ex),
        .read_data1_in(read_data1_id_ex),
        .read_data2_in(read_data2_id_ex),
        .immediate_in(immediate_id_ex),
        .instruction_in(instruction_id_ex),

        .Branch_in(Branch_id_ex),
        .MemRead_in(MemRead_id_ex),
        .MemtoReg_in(MemtoReg_id_ex),
        .MemWrite_in(MemWrite_id_ex),
        .ALUSrc_in(ALUSrc_id_ex),
        .RegWrite_in(RegWrite_id_ex),

        .alu_ctrl_in(alu_ctrl_id_ex),

        .addr_out(addr_ex_wb),
        .alu_result_out(alu_result_ex_wb),
        .write_data_out(write_data_ex_wb),
        .instruction_out(instruction_ex_wb),

        .MemRead_out(MemRead_ex_wb),
        .MemtoReg_out(MemtoReg_ex_wb),
        .MemWrite_out(MemWrite_ex_wb),
        .RegWrite_out(RegWrite_ex_wb)
    );

    // =========================================
    // 4. MEMORY + WRITE BACK
    // =========================================

    memory_writeback MEM_WB(
        .clk(clk),
        .rst(rst),

        .addr_in(addr_ex_wb),
        .alu_result_in(alu_result_ex_wb),
        .write_data_in(write_data_ex_wb),
        .instruction_in(instruction_ex_wb),

        .MemRead_in(MemRead_ex_wb),
        .MemWrite_in(MemWrite_ex_wb),
        .MemtoReg_in(MemtoReg_ex_wb),
        .RegWrite_in(RegWrite_ex_wb),

        .write_back_data(write_back_data),
        .instruction_out(instruction_wb),
        .RegWrite_out(RegWrite_wb)
    );

endmodule
