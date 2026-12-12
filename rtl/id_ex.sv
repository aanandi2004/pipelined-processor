module id_ex(
    input clk,rst,
    input logic [31:0] pc_in,
    input logic [31:0] read_data_1,
    input logic [31:0] read_data_2,
    input logic [31:0] imm_gen_in,
    output logic [31:0] pc_out,
    output logic [31:0] read_data_1_out,
    output logic [31:0] read_data_2_out,
    output logic [31:0] imm_gen_out
);

always_ff @(posedge clk) begin
    if(!rst) begin //negedge rst
        pc_out <= 0;
        read_data_1_out <=0 ;
        read_data_2_out <= 0;
        imm_gen_out <= 0;
    end
    else begin
        pc_out <= pc_in;
        read_data_1_out <= read_data_1;
        read_data_2_out <= read_data_2;
        imm_gen_out <= imm_gen_in;
    end
end
endmodule