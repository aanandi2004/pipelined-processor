
module execution_stage(
    input logic clk,
    input logic rst,

    // Inputs from Instruction Decode
    input logic [31:0] pc_in,
    input logic [31:0] read_data1_in,
    input logic [31:0] read_data2_in,
    input logic [31:0] immediate_in,
    input logic [31:0] instruction_in,

    input logic Branch_in,
    input logic MemRead_in,
    input logic MemtoReg_in,
    input logic MemWrite_in,
    input logic ALUSrc_in,
    input logic RegWrite_in,

    input logic [2:0] alu_ctrl_in,

    // Outputs to Memory + Write Back
    output logic [31:0] addr_out,
    output logic [31:0] alu_result_out,
    output logic [31:0] write_data_out,
    output logic [31:0] instruction_out,

    output logic MemRead_out,
    output logic MemtoReg_out,
    output logic MemWrite_out,
    output logic RegWrite_out
);

    // Internal signals
    logic [31:0] alu_input2;
    logic [31:0] alu_result;

    logic [5:0] alu_sel;

    logic carry;
    logic borrow;
    logic overflow;
    logic zero;
    logic negative;

    // 1. ALU Input MUX
    mux_alu ALU_MUX(
        .read_data2(read_data2_in),
        .imm(immediate_in),
        .alusrc(ALUSrc_in),
        .alu_input2(alu_input2)
    );

    // 2. ALU Control Encoding Conversion
    always_comb begin
        case(alu_ctrl_in)

            3'b000: alu_sel = 6'b000000; // ADD
            3'b001: alu_sel = 6'b000001; // SUB
            3'b011: alu_sel = 6'b000011; // XOR
            3'b100: alu_sel = 6'b000100; // AND
            3'b101: alu_sel = 6'b000101; // OR

            default: alu_sel = 6'b000000;

        endcase
    end

    // 3. ALU
    alu ALU(
        .a(read_data1_in),
        .b(alu_input2),
        .sel(alu_sel),
        .alu_out(alu_result),
        .carry(carry),
        .borrow(borrow),
        .overflow(overflow),
        .zero(zero),
        .negative(negative)
    );

    // 4. EX/WB Pipeline Register
    ex_wb EXWB(
        .clk(clk),
        .rst(rst),

        .addr_in(alu_result),
        .zero(zero),
        .alu_res(alu_result),
        .read_data_2(read_data2_in),
        .instruction_in(instruction_in),

        .Branch_in(Branch_in),
        .MemRead_in(MemRead_in),
        .MemtoReg_in(MemtoReg_in),
        .MemWrite_in(MemWrite_in),
        .RegWrite_in(RegWrite_in),

        .addr_out(addr_out),
        .zero_out(),
        .alu_res_out(alu_result_out),
        .write_data_out(write_data_out),
        .instruction_out(instruction_out),

        .Branch_out(),
        .MemRead_out(MemRead_out),
        .MemtoReg_out(MemtoReg_out),
        .MemWrite_out(MemWrite_out),
        .RegWrite_out(RegWrite_out)
    );

endmodule
