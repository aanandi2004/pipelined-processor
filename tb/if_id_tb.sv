module tb_if_id;

    logic clk, rst;
    logic [31:0] pc_in;
    logic [31:0] instr_mem_out;

    logic [31:0] pc_out;
    logic [31:0] if_id_out;

    // DUT
    if_id uut (
        .clk(clk),
        .rst(rst),
        .pc_in(pc_in),
        .instr_mem_out(instr_mem_out),
        .pc_out(pc_out),
        .if_id_out(if_id_out)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin

        $dumpfile("if_id.vcd");
        $dumpvars(0, tb_if_id);

        $monitor("TIME=%0t | CLK=%b | RST=%b | PC_IN=%0d | INSTR_IN=%0d | PC_OUT=%0d | INSTR_OUT=%0d",
         $time, clk, rst, pc_in, instr_mem_out, pc_out, if_id_out);

        clk = 0;
        rst = 0;

        pc_in = 0;
        instr_mem_out = 0;

        #10;

        rst = 1;

        // Test 1
        pc_in = 32'h00000004;
        instr_mem_out = 32'h00500093;

        #10;

        // Test 2
        pc_in = 32'h00000008;
        instr_mem_out = 32'h00700113;

        #10;

        // Test 3
        pc_in = 32'h0000000C;
        instr_mem_out = 32'h002081B3;

        #10;

        $finish;

    end

endmodule