`timescale 1ns/1ps
module alu #(parameter WIDTH = 8) (
    input  wire [WIDTH-1:0] a, b,
    input  wire [2:0] op,
    output reg [WIDTH-1:0] result,
    output reg carry, overflow,
    output wire zero, negative
);
    localparam ADD = 3'd0, SUB = 3'd1, AND_OP = 3'd2, OR_OP = 3'd3,
               XOR_OP = 3'd4, INV = 3'd5, SHL = 3'd6, SHR = 3'd7;

    assign zero = (result == 0);
    assign negative = result[WIDTH-1];

    always @* begin
        carry = 0;
        overflow = 0;
        case (op)
            ADD: begin
                {carry, result} = {1'b0, a} + {1'b0, b};
                overflow = (a[WIDTH-1] == b[WIDTH-1]) && (result[WIDTH-1] != a[WIDTH-1]);
            end
            SUB: begin
                result = a - b;
                carry = (a >= b); // No borrow
                overflow = (a[WIDTH-1] != b[WIDTH-1]) && (result[WIDTH-1] != a[WIDTH-1]);
            end
            AND_OP: result = a & b;
            OR_OP:  result = a | b;
            XOR_OP: result = a ^ b;
            INV:    result = ~a;
            SHL: begin
                result = a << 1;
                carry = a[WIDTH-1];
            end
            SHR: begin
                result = a >> 1;
                carry = a[0];
            end
            default: result = 0;
        endcase
    end
endmodule

