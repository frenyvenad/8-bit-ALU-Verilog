module ALU_8bit (
    input  [7:0] A,
    input  [7:0] B,
    input  [2:0] S,
    output reg [7:0] F,
    output reg       Carry,
    output reg       Zero,
    output reg       Overflow
);

reg [8:0] Temp;

always @(*) begin

    // Default values
    F        = 8'b0;
    Carry    = 1'b0;
    Overflow = 1'b0;
    Temp     = 9'b0;

    case (S)

        3'b000: begin              // A + B
            Temp  = {1'b0, A} + {1'b0, B};
            F     = Temp[7:0];
            Carry = Temp[8];
            Overflow = (~(A[7] ^ B[7])) & (F[7] ^ A[7]);
        end

        3'b001: begin              // A - B
            F = A - B;
            Overflow = (A[7] ^ B[7]) & (F[7] ^ A[7]);
        end

        3'b010: begin              // A AND B
            F = A & B;
        end

        3'b011: begin              // A OR B
            F = A | B;
        end

        3'b100: begin              // A XOR B
            F = A ^ B;
        end

        3'b101: begin              // NOT A
            F = ~A;
        end

        3'b110: begin              // A + 1
            Temp  = {1'b0, A} + 9'b000000001;
            F     = Temp[7:0];
            Carry = Temp[8];
        end

        3'b111: begin              // A - 1
            F = A - 1'b1;
        end

    endcase

    // Zero flag
    if (F == 8'b0)
        Zero = 1'b1;
    else
        Zero = 1'b0;

end

endmodule
