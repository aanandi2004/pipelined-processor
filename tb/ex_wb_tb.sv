module tb_ex_wb;

    logic clk, rst;

    logic [31:0] addr_in;
    logic zero;
    logic [31:0] alu_res;
    logic [31:0] read_data_2;
    logic [31:0] instruction_in;

    logic MemRead_in;
    logic MemtoReg_in;
    logic MemWrite_in;
    logic RegWrite_in;

    logic [31:0] addr_out;
    logic [31:0] alu_res_out;
    logic [31:0] write_data_out;
    logic [31:0] instruction_out;

    logic MemRead_out;
    logic MemtoReg_out;
    logic MemWrite_out;
    logic RegWrite_out;

    ex_wb uut (
        .clk(clk),
        .rst(rst),

        .addr_in(addr_in),
        .zero(zero),
        .alu_res(alu_res),
        .read_data_2(read_data_2),
        .instruction_in(instruction_in),

        .MemRead_in(MemRead_in),
        .MemtoReg_in(MemtoReg_in),
        .MemWrite_in(MemWrite_in),
        .RegWrite_in(RegWrite_in),

        .addr_out(addr_out),
        .alu_res_out(alu_res_out),
        .write_data_out(write_data_out),
        .instruction_out(instruction_out),

        .MemRead_out(MemRead_out),
        .MemtoReg_out(MemtoReg_out),
        .MemWrite_out(MemWrite_out),
        .RegWrite_out(RegWrite_out)
    );

    always #5 clk = ~clk;

    initial begin

        $dumpfile("ex_wb.vcd");
        $dumpvars(0, tb_ex_wb);

        $monitor("TIME=%0t | CLK=%b | RST=%b | ADDR=%0d | ALU=%0d | WRITE_DATA=%0d | INSTR=%0d | MemRead=%b | MemWrite=%b | MemtoReg=%b | RegWrite=%b",
         $time, clk, rst, addr_out, alu_res_out, write_data_out,
         instruction_out, MemRead_out, MemWrite_out,
         MemtoReg_out, RegWrite_out);

        clk = 0;
        rst = 0;

        addr_in = 0;
        zero = 0;
        alu_res = 0;
        read_data_2 = 0;
        instruction_in = 0;

        MemRead_in = 0;
        MemtoReg_in = 0;
        MemWrite_in = 0;
        RegWrite_in = 0;

        #10;

        rst = 1;

        // Test 1: ADD result
        addr_in = 32'd15;
        alu_res = 32'd15;
        read_data_2 = 32'd0;
        instruction_in = 32'h002081B3;

        RegWrite_in = 1;

        #10;

        // Test 2: SW
        addr_in = 32'd108;
        alu_res = 32'd108;
        read_data_2 = 32'd500;
        instruction_in = 32'h00552423;

        RegWrite_in = 0;
        MemWrite_in = 1;

        #10;

        // Test 3: LW
        addr_in = 32'd108;
        alu_res = 32'd108;
        read_data_2 = 0;
        instruction_in = 32'h00852283;

        MemWrite_in = 0;
        MemRead_in = 1;
        MemtoReg_in = 1;
        RegWrite_in = 1;

        #10;

        $finish;

    end

endmodule