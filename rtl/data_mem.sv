module data_mem(
    input  logic        clk,
    input  logic        rst,
    input  logic [31:0] add,
    input  logic [31:0] write_data,
    output logic [31:0] read_out,
    input  logic        memwrite,
    input  logic        memread
);

    logic [31:0] mem [0:31];

    // SW - Memory Write
    always_ff @(posedge clk) begin

        if (!rst) begin
            for (int i = 0; i < 32; i++)
                mem[i] <= 32'b0;
        end

        else if (memwrite) begin
            mem[add] <= write_data;
        end

    end

    // LW - Combinational Memory Read
    always_comb begin

        if (!rst)
            read_out = 32'b0;

        else if (memread)
            read_out = mem[add];

        else
            read_out = 32'b0;

    end

endmodule