
module alu (
    input  logic [31:0] a,
    input  logic [31:0] b,
    input  logic [3:0]  sel,

    output logic [31:0] alu_out,
    output logic carry,
    output logic borrow,
    output logic overflow,
    output logic zero,
    output logic negative
);

    logic [32:0] temp;
    logic [31:0] sub_result;

    always_comb begin

        alu_out    = 32'b0;
        carry      = 1'b0;
        borrow     = 1'b0;
        overflow   = 1'b0;
        zero       = 1'b0;
        negative   = 1'b0;
        temp       = 33'b0;
        sub_result = 32'b0;

        case (sel)

            // 1. ADD / ADDI
            4'b0000: begin
                temp = {1'b0, a} + {1'b0, b};
                alu_out = temp[31:0];
                carry = temp[32];

                overflow = (~(a[31] ^ b[31])) &
                           (alu_out[31] ^ a[31]);
            end

            // 2. SUB
            4'b0001: begin
                sub_result = a - b;
                alu_out = sub_result;
                borrow = (a < b);

                overflow = (a[31] ^ b[31]) &
                           (alu_out[31] ^ a[31]);
            end

            // 3. XOR / XORI
            4'b0010: begin
                alu_out = a ^ b;
            end

            // 4. AND / ANDI
            4'b0011: begin
                alu_out = a & b;
            end

            // 5. OR / ORI
            4'b0100: begin
                alu_out = a | b;
            end

            // 6. SLL / SLLI
            4'b0101: begin
                alu_out = a << b[4:0];
            end

            // 7. SRL / SRLI
            4'b0110: begin
                alu_out = a >> b[4:0];
            end

            // 8. SRA / SRAI
            4'b0111: begin
                alu_out = $signed(a) >>> b[4:0];
            end

            // 9. SLT / SLTI
            4'b1000: begin
                alu_out = ($signed(a) < $signed(b)) ? 32'd1 : 32'd0;
            end

            // 10. SLTU / SLTIU
            4'b1001: begin
                alu_out = (a < b) ? 32'd1 : 32'd0;
            end

            // 11. BEQ
            4'b1010: begin
                alu_out = (a == b) ? 32'd1 : 32'd0;
            end

            // 12. BNE
            4'b1011: begin
                alu_out = (a != b) ? 32'd1 : 32'd0;
            end

            // 13. BLT
            4'b1100: begin
                alu_out = ($signed(a) < $signed(b)) ? 32'd1 : 32'd0;
            end

            // 14. BGE
            4'b1101: begin
                alu_out = ($signed(a) >= $signed(b)) ? 32'd1 : 32'd0;
            end

            // 15. BLTU
            4'b1110: begin
                alu_out = (a < b) ? 32'd1 : 32'd0;
            end

            // 16. BGEU
            4'b1111: begin
                alu_out = (a >= b) ? 32'd1 : 32'd0;
            end

            default: begin
                alu_out = 32'b0;
            end

        endcase

        zero = (alu_out == 32'b0);
        negative = alu_out[31];

    end

endmodule
