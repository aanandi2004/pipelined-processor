module if_id(
    input logic clk, rst, flush,
    input logic [31:0] pc_in,
    input logic [31:0] instr_mem_out,
    output logic [31:0] pc_out,
    output logic [31:0] if_id_out
);

always_ff @(posedge clk) begin
    if(!rst || flush) begin
        pc_out <= 0;
        if_id_out <= 0;
    end
    else begin
        pc_out <= pc_in;
        if_id_out <= instr_mem_out;
    end
end

endmodule