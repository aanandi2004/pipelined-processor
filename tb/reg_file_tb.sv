module tb_Register_Pipeline;

    logic clk, rst, regwrite;

    logic [31:0] instr_read;
    logic [31:0] instr_write;
    logic [31:0] write_data;

    logic [31:0] out1, out2;

    Register_Pipeline uut (
        .clk(clk),
        .rst(rst),
        .instr_read(instr_read),
        .instr_write(instr_write),
        .regwrite(regwrite),
        .write_data(write_data),
        .out1(out1),
        .out2(out2)
    );

    always #5 clk = ~clk;

    initial begin

        $dumpfile("Register_Pipeline.vcd");
        $dumpvars(0, tb_Register_Pipeline);

        $monitor("TIME=%0t | CLK=%b | RST=%b | INSTR_READ=%0d | INSTR_WRITE=%0d | WRITE_DATA=%0d | OUT1=%0d | OUT2=%0d | REGWRITE=%b",
         $time, clk, rst, instr_read, instr_write,
         write_data, out1, out2, regwrite);

        clk = 0;
        rst = 0;

        instr_read = 0;
        instr_write = 0;
        write_data = 0;
        regwrite = 0;

        #10;

        rst = 1;

        // Write 25 into x5
        instr_write = 32'h00000293;
        write_data = 32'd25;
        regwrite = 1;

        #10;

        // Write 50 into x6
        instr_write = 32'h00000313;
        write_data = 32'd50;

        #10;

        // Read x5 and x6
        instr_read = 32'h006283B3;
        regwrite = 0;

        #5;

        $display("Register x5 = %0d", out1);
        $display("Register x6 = %0d", out2);

        // Test x0
        instr_read = 32'h00000033;

        #10;

        $display("Register x0 = %0d", out1);

        $finish;

    end

endmodule