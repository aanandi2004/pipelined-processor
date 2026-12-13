
module memory_writeback(
    input logic clk,
    input logic rst,

    // Inputs from Execution Stage
    input logic [31:0] addr_in,
    input logic [31:0] alu_result_in,
    input logic [31:0] write_data_in,
    input logic [31:0] instruction_in,

    input logic MemRead_in,
    input logic MemWrite_in,
    input logic MemtoReg_in,
    input logic RegWrite_in,

    // Outputs to Register File
    output logic [31:0] write_back_data,
    output logic [31:0] instruction_out,
    output logic RegWrite_out
);

    // Internal signal
    logic [31:0] mem_read_data;

    // Pass instruction and control signal
    assign instruction_out = instruction_in;
    assign RegWrite_out = RegWrite_in;

    // 1. Data Memory
    data_mem DM(
        .clk(clk),
        .rst(rst),
        .add(addr_in),
        .write_data(write_data_in),
        .read_out(mem_read_data),
        .memwrite(MemWrite_in),
        .memread(MemRead_in)
    );

    // 2. Write Back MUX
    mux_wb WB_MUX(
        .alu_result(alu_result_in),
        .mem_read_data(mem_read_data),
        .memtoreg(MemtoReg_in),
        .write_data(write_back_data)
    );

endmodule
