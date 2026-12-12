module pipelined_processor(
    input logic clk,
    input logic rst
);

    // =========================================
    // IF STAGE
    // =========================================

    logic [31:0] pc_current;
    logic [31:0] pc_next;
    logic [31:0] pc_plus4;
    logic [31:0] instr_mem_out;

    // =========================================
    // IF/ID OUTPUTS
    // =========================================

    logic [31:0] pc_out;
    logic [31:0] if_id_out;

    // =========================================
    // ID STAGE
    // =========================================

    logic [31:0] read_data1;
    logic [31:0] read_data2;

    logic [31:0] imm_i;
    logic [31:0] immediate;

    logic Branch;
    logic MemRead;
    logic MemtoReg;
    logic MemWrite;
    logic ALUSrc;
    logic RegWrite;

    logic [1:0] ALUOp;
    logic [2:0] alu_ctrl_out;

    // =========================================
    // ID/EX OUTPUTS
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
    // EX STAGE
    // =========================================

    logic [31:0] alu_input2;
    logic [31:0] alu_out;

    logic carry;
    logic borrow;
    logic overflow;
    logic zero;
    logic negative;

    logic [5:0] alu_sel;

    logic [31:0] branch_target;
    logic pcsrc;

    logic [31:0] ex_read_data1;
    logic [31:0] ex_read_data2;

    // =========================================
    // EX/WB OUTPUTS
    // =========================================

    logic [31:0] addr_out;
    logic zero_out;
    logic [31:0] alu_res_out;
    logic [31:0] write_data_out;
    logic [31:0] instruction_out;

    logic Branch_out;
    logic MemRead_out;
    logic MemtoReg_out;
    logic MemWrite_out;
    logic RegWrite_out;

    // =========================================
    // MEM + WB STAGE
    // =========================================

    logic [31:0] mem_read_data;
    logic [31:0] write_back_data;

    // =========================================
    // PIPELINE CONTROL
    // =========================================

    logic flush;

    assign flush = pcsrc;

    // =========================================
    // 1. PROGRAM COUNTER
    // =========================================

    pc PC(
        .clk(clk),
        .rst(rst),
        .pc_in(pc_next),
        .pc_out(pc_current)
    );

    // =========================================
    // 2. INSTRUCTION MEMORY
    // =========================================

    inst_mem IM(
        .addr(pc_current),
        .instruction(instr_mem_out)
    );

    // =========================================
    // 3. PC + 4
    // =========================================

    adder PC_ADDER(
        .a(pc_current),
        .b(32'd4),
        .sum(pc_plus4)
    );

    // =========================================
    // 4. IF/ID PIPELINE REGISTER
    // =========================================

    if_id IFID(
        .clk(clk),
        .rst(rst),
        .flush(flush),
        .pc_in(pc_current),
        .instr_mem_out(instr_mem_out),
        .pc_out(pc_out),
        .if_id_out(if_id_out)
    );

    // =========================================
    // 5. CONTROL UNIT
    // =========================================

    control CTRL(
        .opcode(if_id_out[6:0]),
        .Branch(Branch),
        .MemRead(MemRead),
        .MemtoReg(MemtoReg),
        .ALUOp(ALUOp),
        .MemWrite(MemWrite),
        .ALUSrc(ALUSrc),
        .RegWrite(RegWrite)
    );

    // =========================================
    // 6. REGISTER FILE
    // =========================================

    Register_Pipeline RF(
        .clk(clk),
        .rst(rst),
        .instr_read(if_id_out),
        .instr_write(instruction_out),
        .regwrite(RegWrite_out),
        .write_data(write_back_data),
        .out1(read_data1),
        .out2(read_data2)
    );

    // =========================================
    // 7. IMMEDIATE GENERATOR
    // =========================================

    imm_gen IMM_GEN(
        .instr(if_id_out),
        .out(imm_i)
    );

    assign immediate = imm_i;

    // =========================================
    // 8. ALU CONTROL
    // =========================================

    alu_control ALU_CTRL(
        .funct7(if_id_out[31:25]),
        .funct3(if_id_out[14:12]),
        .ALUOp(ALUOp),
        .alu_ctrl_out(alu_ctrl_out)
    );

    // =========================================
    // 9. ID/EX PIPELINE REGISTER
    // =========================================

    id_ex IDEX(
        .clk(clk),
        .rst(rst),
        .flush(flush),

        .pc_in(pc_out),
        .read_data_1(read_data1),
        .read_data_2(read_data2),
        .imm_gen_in(immediate),
        .instruction_in(if_id_out),

        .Branch_in(Branch),
        .MemRead_in(MemRead),
        .MemtoReg_in(MemtoReg),
        .MemWrite_in(MemWrite),
        .ALUSrc_in(ALUSrc),
        .RegWrite_in(RegWrite),
        .ALUOp_in(ALUOp),
        .alu_ctrl_in(alu_ctrl_out),

        .pc_out(pc_id_ex),
        .read_data_1_out(read_data1_id_ex),
        .read_data_2_out(read_data2_id_ex),
        .imm_gen_out(immediate_id_ex),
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
    // 10. FORWARDING FROM WB TO EX
    // =========================================

    always_comb begin

        ex_read_data1 = read_data1_id_ex;
        ex_read_data2 = read_data2_id_ex;

        if(RegWrite_out &&
           (instruction_out[11:7] != 0) &&
           (instruction_out[11:7] == instruction_id_ex[19:15]))
            ex_read_data1 = write_back_data;

        if(RegWrite_out &&
           (instruction_out[11:7] != 0) &&
           (instruction_out[11:7] == instruction_id_ex[24:20]))
            ex_read_data2 = write_back_data;

    end

    // =========================================
    // 11. ALU INPUT MUX
    // =========================================

    mux_alu ALU_MUX(
        .read_data2(ex_read_data2),
        .imm(immediate_id_ex),
        .alusrc(ALUSrc_id_ex),
        .alu_input2(alu_input2)
    );

    // =========================================
    // 12. ALU CONTROL ENCODING CONVERSION
    // =========================================

    always_comb begin

        case(alu_ctrl_id_ex)

            3'b000: alu_sel = 6'b000000; // ADD
            3'b001: alu_sel = 6'b000001; // SUB
            3'b011: alu_sel = 6'b000011; // XOR
            3'b100: alu_sel = 6'b000100; // AND
            3'b101: alu_sel = 6'b000101; // OR

            default: alu_sel = 6'b000000;

        endcase

    end

    // =========================================
    // 13. ALU
    // =========================================

    alu ALU(
        .a(ex_read_data1),
        .b(alu_input2),
        .sel(alu_sel),
        .alu_out(alu_out),
        .carry(carry),
        .borrow(borrow),
        .overflow(overflow),
        .zero(zero),
        .negative(negative)
    );

    // =========================================
    // 14. BRANCH TARGET
    // =========================================

    adder BRANCH_ADDER(
        .a(pc_id_ex),
        .b(immediate_id_ex),
        .sum(branch_target)
    );

    // =========================================
    // 15. BRANCH CONTROL
    // =========================================

    branch_control BRANCH_CTRL(
        .branch(Branch_id_ex),
        .zero(zero),
        .pcsrc(pcsrc)
    );

    // =========================================
    // 16. PC MUX
    // =========================================

    mux_pc PC_MUX(
        .pc_plus4(pc_plus4),
        .branch_target(branch_target),
        .pcsrc(pcsrc),
        .pc_next(pc_next)
    );

    // =========================================
    // 17. EX/WB PIPELINE REGISTER
    // =========================================

    ex_wb EXWB(
        .clk(clk),
        .rst(rst),

        .addr_in(alu_out),
        .zero(zero),
        .alu_res(alu_out),
        .read_data_2(ex_read_data2),
        .instruction_in(instruction_id_ex),

        .Branch_in(Branch_id_ex),
        .MemRead_in(MemRead_id_ex),
        .MemtoReg_in(MemtoReg_id_ex),
        .MemWrite_in(MemWrite_id_ex),
        .RegWrite_in(RegWrite_id_ex),

        .addr_out(addr_out),
        .zero_out(zero_out),
        .alu_res_out(alu_res_out),
        .write_data_out(write_data_out),
        .instruction_out(instruction_out),

        .Branch_out(Branch_out),
        .MemRead_out(MemRead_out),
        .MemtoReg_out(MemtoReg_out),
        .MemWrite_out(MemWrite_out),
        .RegWrite_out(RegWrite_out)
    );

    // =========================================
    // 18. DATA MEMORY
    // =========================================

    data_mem DM(
        .clk(clk),
        .rst(rst),
        .add(addr_out),
        .write_data(write_data_out),
        .read_out(mem_read_data),
        .memwrite(MemWrite_out),
        .memread(MemRead_out)
    );

    // =========================================
    // 19. WRITE BACK MUX
    // =========================================

    mux_wb WB_MUX(
        .alu_result(alu_res_out),
        .mem_read_data(mem_read_data),
        .memtoreg(MemtoReg_out),
        .write_data(write_back_data)
    );

endmodule