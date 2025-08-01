// File: rtl/alu.v
module alu (
    input  [3:0] A,
    input  [3:0] B,
    input  [2:0] SEL,
    output reg [3:0] Y,
    output reg CarryOut,
    output ZeroFlag
);

    always @(*) begin
        CarryOut = 0;
        case (SEL)
            3'b000: {CarryOut, Y} = A + B;     // ADD
            3'b001: {CarryOut, Y} = A - B;     // SUB
            3'b010: Y = A & B;                 // AND
            3'b011: Y = A | B;                 // OR
            3'b100: Y = A ^ B;                 // XOR
            3'b101: Y = ~A;                    // NOT A
            3'b110: Y = A << 1;                // Shift Left
            default: Y = 4'b0000;
        endcase
    end

    assign ZeroFlag = (Y == 4'b0000);

endmodule
