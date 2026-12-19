
module tb_alu;

    logic [31:0] a, b;
    logic [5:0] sel;

    logic [31:0] alu_out;
    logic carry, borrow, overflow, zero, negative;

    // DUT
    alu uut (
        .a(a),
        .b(b),
        .sel(sel),
        .alu_out(alu_out),
        .carry(carry),
        .borrow(borrow),
        .overflow(overflow),
        .zero(zero),
        .negative(negative)
    );

    initial begin

        $dumpfile("alu.vcd");
        $dumpvars(0, tb_alu);

        $monitor("Time=%0t | SEL=%b | A=%b | B=%b | ALU_OUT=%b | Carry=%b | Borrow=%b | Overflow=%b | Zero=%b | Negative=%b",
                 $time, sel, a, b, alu_out, carry, borrow, overflow, zero, negative);

        // Initial values
        a = 32'd10;
        b = 32'd2;

        // 1. ADD
sel = 4'b0000; #10;

// 2. SUB
sel = 4'b0001; #10;

// 3. XOR
sel = 4'b0010; #10;

// 4. AND
sel = 4'b0011; #10;

// 5. OR
sel = 4'b0100; #10;

// 6. SLL
sel = 4'b0101; #10;

// 7. SRL
sel = 4'b0110; #10;

// 8. SRA
sel = 4'b0111; #10;

// 9. SLT
sel = 4'b1000; #10;

// 10. SLTU
sel = 4'b1001; #10;

// 11. BEQ
sel = 4'b1010; #10;

// 12. BNE
sel = 4'b1011; #10;

// 13. BLT
sel = 4'b1100; #10;

// 14. BGE
sel = 4'b1101; #10;

// 15. BLTU
sel = 4'b1110; #10;

// 16. BGEU
sel = 4'b1111; #10;

        $finish;

    end

endmodule
