// File: rtl/alu_tb.v
`timescale 1ns / 1ps

module alu_tb;
    reg [3:0] A, B;
    reg [2:0] SEL;
    wire [3:0] Y;
    wire CarryOut, ZeroFlag;

    alu uut (
        .A(A), .B(B), .SEL(SEL),
        .Y(Y), .CarryOut(CarryOut), .ZeroFlag(ZeroFlag)
    );

    initial begin
        $display("A\tB\tSEL\tY\tC\tZ");
        A = 4'd3;  B = 4'd2;  SEL = 3'b000; #10; // ADD
        A = 4'd7;  B = 4'd2;  SEL = 3'b001; #10; // SUB
        A = 4'd5;  B = 4'd3;  SEL = 3'b010; #10; // AND
        A = 4'd5;  B = 4'd3;  SEL = 3'b011; #10; // OR
        A = 4'd6;  B = 4'd3;  SEL = 3'b100; #10; // XOR
        A = 4'd9;  B = 4'd0;  SEL = 3'b101; #10; // NOT A
        A = 4'd2;  B = 4'd0;  SEL = 3'b110; #10; // SHL
        $finish;
    end

    initial begin
        $monitor("%d\t%d\t%b\t%d\t%b\t%b", A, B, SEL, Y, CarryOut, ZeroFlag);
    end
endmodule
