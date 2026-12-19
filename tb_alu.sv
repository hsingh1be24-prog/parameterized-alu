`timescale 1ns/1ps
module tb_alu;
    parameter WIDTH = 8;
    localparam LIMIT = 1 << WIDTH;
    reg [WIDTH-1:0] a, b, expected;
    reg [2:0] op;
    wire [WIDTH-1:0] result;
    wire carry, overflow, zero, negative;
    integer i, j, k, signed_result;
    reg expected_carry, expected_overflow;

    alu #(WIDTH) dut(a, b, op, result, carry, overflow, zero, negative);

    initial begin
        for (k = 0; k < 8; k = k + 1)
            for (i = 0; i < LIMIT; i = i + 1)
                for (j = 0; j < LIMIT; j = j + 1) begin
                    a = i;
                    b = j;
                    op = k;
                    signed_result = 0;
                    expected_carry = 0;
                    case (k)
                        0: begin
                            expected = i + j;
                            expected_carry = (i + j >= LIMIT);
                            signed_result = $signed(a) + $signed(b);
                        end
                        1: begin
                            expected = i - j;
                            expected_carry = (i >= j);
                            signed_result = $signed(a) - $signed(b);
                        end
                        2: expected = i & j;
                        3: expected = i | j;
                        4: expected = i ^ j;
                        5: expected = LIMIT - 1 - i;
                        6: begin
                            expected = i * 2;
                            expected_carry = (i >= LIMIT/2);
                        end
                        7: begin
                            expected = i / 2;
                            expected_carry = i % 2;
                        end
                    endcase
                    expected_overflow = signed_result < -(LIMIT/2) || signed_result >= LIMIT/2;
                    #1;
                    if ({result, carry, overflow, zero, negative} !==
                        {expected, expected_carry, expected_overflow, (expected == 0), expected[WIDTH-1]})
                        $fatal(1, "Mismatch op=%d a=%h b=%h result=%h flags=%b",
                               op, a, b, result, {carry, overflow, zero, negative});
                end
        $display("PASS ALU width=%0d cases=%0d", WIDTH, 8*LIMIT*LIMIT);
        $finish;
    end
endmodule
