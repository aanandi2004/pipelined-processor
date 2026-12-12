
module pipelined_processor_tb;

    logic clk;
    logic rst;

    // DUT
    pipelined_processor dut (
        .clk(clk),
        .rst(rst)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin

        $dumpfile("pipelined_processor.vcd");
        $dumpvars(0, pipelined_processor_tb);

        $monitor("TIME=%0t | CLK=%b | RST=%b | PC=%0d | INSTR_MEM=%0d | IF_ID=%0d | ID_EX=%0d | RD1=%0d | RD2=%0d | IMM=%0d | ALU=%0d | EX_WB=%0d | WRITEBACK=%0d | x1=%0d | x2=%0d | x3=%0d | x4=%0d",
    $time,
    clk,
    rst,
    dut.pc_current,
    dut.instr_mem_out,
    dut.if_id_out,
    dut.instruction_id_ex,
    dut.read_data1_id_ex,
    dut.read_data2_id_ex,
    dut.immediate_id_ex,
    dut.alu_out,
    dut.instruction_out,
    dut.write_back_data,
    dut.RF.mem[1],
    dut.RF.mem[2],
    dut.RF.mem[3],
    dut.RF.mem[4]
);

        // Initial values
        clk = 0;
        rst = 0;

        // Initialize Instruction Memory
        for (int i = 0; i < 1024; i++)
            dut.IM.mem[i] = 8'h00;

        // =================================
        // INSTRUCTION 1: ADDI x1, x0, 5
        // =================================
        dut.IM.mem[0] = 8'h93;
        dut.IM.mem[1] = 8'h00;
        dut.IM.mem[2] = 8'h50;
        dut.IM.mem[3] = 8'h00;

        // =================================
        // INSTRUCTION 2: ADDI x2, x0, 7
        // =================================
        dut.IM.mem[4] = 8'h13;
        dut.IM.mem[5] = 8'h01;
        dut.IM.mem[6] = 8'h70;
        dut.IM.mem[7] = 8'h00;

        // =================================
        // INSTRUCTION 3: ADDI x3, x0, 12
        // =================================
        dut.IM.mem[8] = 8'h93;
        dut.IM.mem[9] = 8'h01;
        dut.IM.mem[10] = 8'hC0;
        dut.IM.mem[11] = 8'h00;

        // =================================
        // INSTRUCTION 4: ADDI x4, x0, 20
        // =================================
        dut.IM.mem[12] = 8'h13;
        dut.IM.mem[13] = 8'h02;
        dut.IM.mem[14] = 8'h40;
        dut.IM.mem[15] = 8'h01;

        // Release reset
        #12;
        rst = 1;

        // Allow pipeline to execute
        #100;

        $display("PROCESSOR TEST COMPLETED");

        $finish;

    end

endmodule
