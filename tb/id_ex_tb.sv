module tb_id_ex;

    logic clk, rst;

    logic [31:0] pc_in;
    logic [31:0] read_data_1;
    logic [31:0] read_data_2;
    logic [31:0] imm_gen_in;
    logic [31:0] instruction_in;

    logic Branch_in;
    logic MemRead_in;
    logic MemtoReg_in;
    logic MemWrite_in;
    logic ALUSrc_in;
    logic RegWrite_in;

    logic [1:0] ALUOp_in;
    logic [3:0] alu_ctrl_in;

    logic [31:0] pc_out;
    logic [31:0] read_data_1_out;
    logic [31:0] read_data_2_out;
    logic [31:0] imm_gen_out;
    logic [31:0] instruction_out;

    logic Branch_out;
    logic MemRead_out;
    logic MemtoReg_out;
    logic MemWrite_out;
    logic ALUSrc_out;
    logic RegWrite_out;

    logic [1:0] ALUOp_out;
    logic [3:0] alu_ctrl_out;

    // DUT
    id_ex uut (
        .clk(clk),
        .rst(rst),

        .pc_in(pc_in),
        .read_data_1(read_data_1),
        .read_data_2(read_data_2),
        .imm_gen_in(imm_gen_in),
        .instruction_in(instruction_in),

        .Branch_in(Branch_in),
        .MemRead_in(MemRead_in),
        .MemtoReg_in(MemtoReg_in),
        .MemWrite_in(MemWrite_in),
        .ALUSrc_in(ALUSrc_in),
        .RegWrite_in(RegWrite_in),
        .ALUOp_in(ALUOp_in),
        .alu_ctrl_in(alu_ctrl_in),

        .pc_out(pc_out),
        .read_data_1_out(read_data_1_out),
        .read_data_2_out(read_data_2_out),
        .imm_gen_out(imm_gen_out),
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

    always #5 clk = ~clk;

    initial begin

        $dumpfile("id_ex.vcd");
        $dumpvars(0, tb_id_ex);

        $monitor("TIME=%0t | CLK=%b | RST=%b | PC=%0d | RD1=%0d | RD2=%0d | IMM=%0d | INSTR=%0d | ALUSrc=%b | RegWrite=%b | MemRead=%b | MemWrite=%b",
         $time, clk, rst, pc_out, read_data_1_out, read_data_2_out,
         imm_gen_out, instruction_out, ALUSrc_out,
         RegWrite_out, MemRead_out, MemWrite_out);

        clk = 0;
        rst = 0;

        pc_in = 0;
        read_data_1 = 0;
        read_data_2 = 0;
        imm_gen_in = 0;
        instruction_in = 0;

        Branch_in = 0;
        MemRead_in = 0;
        MemtoReg_in = 0;
        MemWrite_in = 0;
        ALUSrc_in = 0;
        RegWrite_in = 0;
        ALUOp_in = 0;
        alu_ctrl_in = 0;

        #10;

        rst = 1;

        // Test 1: ADDI
        pc_in = 32'h04;
        read_data_1 = 10;
        read_data_2 = 20;
        imm_gen_in = 5;
        instruction_in = 32'h00500093;

        ALUSrc_in = 1;
        RegWrite_in = 1;
        ALUOp_in = 2'b11;
        alu_ctrl_in = 3'b000;

        #10;

        // Test 2: SW
        pc_in = 32'h08;
        read_data_1 = 100;
        read_data_2 = 50;
        imm_gen_in = 8;
        instruction_in = 32'h0020A423;

        MemWrite_in = 1;
        ALUSrc_in = 1;
        RegWrite_in = 0;
        ALUOp_in = 2'b00;
        alu_ctrl_in = 3'b000;

        #10;

        // Test 3: LW
        pc_in = 32'h0C;
        read_data_1 = 100;
        read_data_2 = 0;
        imm_gen_in = 8;
        instruction_in = 32'h0080A183;

        MemWrite_in = 0;
        MemRead_in = 1;
        MemtoReg_in = 1;
        RegWrite_in = 1;
        ALUSrc_in = 1;

        #10;

        $finish;

    end

endmodule