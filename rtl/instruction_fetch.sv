module instruction_fetch(
    input logic clk,
    input logic rst,

    input logic [31:0] branch_target,
    input logic pcsrc,

    output logic [31:0] pc_out,
    output logic [31:0] instruction_out
);

    logic [31:0] pc_current;
    logic [31:0] pc_next;
    logic [31:0] pc_plus4;
    logic [31:0] instr_mem_out;

    // 1. Program Counter
    pc PC(
        .clk(clk),
        .rst(rst),
        .pc_in(pc_next),
        .pc_out(pc_current)
    );

    // 2. Instruction Memory
    inst_mem IM(
        .addr(pc_current),
        .instruction(instr_mem_out)
    );

    // 3. PC + 4
    adder PC_ADDER(
        .a(pc_current),
        .b(32'd4),
        .sum(pc_plus4)
    );

    // 4. PC MUX
    mux_pc PC_MUX(
        .pc_plus4(pc_plus4),
        .branch_target(branch_target),
        .pcsrc(pcsrc),
        .pc_next(pc_next)
    );

    // 5. IF/ID Pipeline Register
    if_id IFID(
        .clk(clk),
        .rst(rst),
        .pc_in(pc_current),
        .instr_mem_out(instr_mem_out),
        .pc_out(pc_out),
        .if_id_out(instruction_out)
    );

endmodule