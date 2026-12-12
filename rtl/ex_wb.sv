//This carries the EX results and the required control signals into your combined MEM + WB stage.
module ex_wb(
    input logic clk, rst,

    input logic [31:0] addr_in,
    input logic zero,
    input logic [31:0] alu_res,
    input logic [31:0] read_data_2,
    input logic [31:0] instruction_in,

    input logic Branch_in,
    input logic MemRead_in,
    input logic MemtoReg_in,
    input logic MemWrite_in,
    input logic RegWrite_in,

    output logic [31:0] addr_out,
    output logic zero_out,
    output logic [31:0] alu_res_out,
    output logic [31:0] write_data_out,
    output logic [31:0] instruction_out,

    output logic Branch_out,
    output logic MemRead_out,
    output logic MemtoReg_out,
    output logic MemWrite_out,
    output logic RegWrite_out
);

always_ff @(posedge clk) begin

    if(!rst) begin
        addr_out <= 0;
        zero_out <= 0;
        alu_res_out <= 0;
        write_data_out <= 0;
        instruction_out <= 0;

        Branch_out <= 0;
        MemRead_out <= 0;
        MemtoReg_out <= 0;
        MemWrite_out <= 0;
        RegWrite_out <= 0;
    end

    else begin
        addr_out <= addr_in;
        zero_out <= zero;
        alu_res_out <= alu_res;
        write_data_out <= read_data_2;
        instruction_out <= instruction_in;

        Branch_out <= Branch_in;
        MemRead_out <= MemRead_in;
        MemtoReg_out <= MemtoReg_in;
        MemWrite_out <= MemWrite_in;
        RegWrite_out <= RegWrite_in;
    end

end

endmodule