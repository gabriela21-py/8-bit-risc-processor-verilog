`timescale 1ns / 1ps

module UC (
    input  [3:0] opcode,
    input  [2:0] operatieUAL,
    input        z,

    output       selAW,
    output       selD,
    output       wR,
    output [1:0] selB,
    output [4:0] opUAL,
    output [1:0] selAddr,
    output       wMD
);

    localparam opcodeR     = 4'd0;
    localparam opcodeANDI  = 4'd1;
    localparam opcodeORI   = 4'd2;
    localparam opcodeADDI  = 4'd3;
    localparam opcodeADDUI = 4'd4;
    localparam opcodeSLTI  = 4'd5;
    localparam opcodeSLTUI = 4'd6;
    localparam opcodeLW    = 4'd7;
    localparam opcodeSW    = 4'd8;
    localparam opcodeBEQ   = 4'd9;
    localparam opcodeJ     = 4'd10;

    localparam operatieUAL_NOP  = 3'd0;
    localparam operatieUAL_AND  = 3'd1;
    localparam operatieUAL_OR   = 3'd2;
    localparam operatieUAL_NOR  = 3'd3;
    localparam operatieUAL_ADD  = 3'd4;
    localparam operatieUAL_SUB  = 3'd5;
    localparam operatieUAL_SLT  = 3'd6;
    localparam operatieUAL_SLTU = 3'd7;

    localparam ctrlNOP    = 13'b0_0_0_00_00000_01_0;
    localparam ctrlAND    = 13'b1_1_1_01_00000_01_0;
    localparam ctrlOR     = 13'b1_1_1_01_00001_01_0;
    localparam ctrlNOR    = 13'b1_1_1_01_01100_01_0;
    localparam ctrlADD    = 13'b1_1_1_01_00010_01_0;
    localparam ctrlSUB    = 13'b1_1_1_01_00110_01_0;
    localparam ctrlSLT    = 13'b1_1_1_01_10111_01_0;
    localparam ctrlSLTU   = 13'b1_1_1_01_00111_01_0;

    localparam ctrlANDI   = 13'b0_1_1_10_00000_01_0;
    localparam ctrlORI    = 13'b0_1_1_10_00001_01_0;
    localparam ctrlADDI   = 13'b0_1_1_11_00010_01_0;
    localparam ctrlADDUI  = 13'b0_1_1_10_00010_01_0;
    localparam ctrlSLTI   = 13'b0_1_1_11_10111_01_0;
    localparam ctrlSLTUI  = 13'b0_1_1_10_00111_01_0;

    localparam ctrlLW     = 13'b0_0_1_10_00010_01_0;
    localparam ctrlSW     = 13'b0_0_0_10_00010_01_1;

    localparam ctrlBEQ_1  = 13'b0_0_0_01_00110_10_0;
    localparam ctrlBEQ_0  = 13'b0_0_0_01_00110_01_0;

    localparam ctrlJ      = 13'b0_0_0_00_00000_11_0;

    reg [12:0] tmp;

    always @(*) begin
        casex ({opcode, operatieUAL, z})
            {opcodeR, operatieUAL_NOP,  1'bx}: tmp = ctrlNOP;
            {opcodeR, operatieUAL_AND,  1'bx}: tmp = ctrlAND;
            {opcodeR, operatieUAL_OR,   1'bx}: tmp = ctrlOR;
            {opcodeR, operatieUAL_NOR,  1'bx}: tmp = ctrlNOR;
            {opcodeR, operatieUAL_ADD,  1'bx}: tmp = ctrlADD;
            {opcodeR, operatieUAL_SUB,  1'bx}: tmp = ctrlSUB;
            {opcodeR, operatieUAL_SLT,  1'bx}: tmp = ctrlSLT;
            {opcodeR, operatieUAL_SLTU, 1'bx}: tmp = ctrlSLTU;

            {opcodeANDI, 3'bxxx, 1'bx}: tmp = ctrlANDI;
            {opcodeORI,  3'bxxx, 1'bx}: tmp = ctrlORI;
            {opcodeADDI, 3'bxxx, 1'bx}: tmp = ctrlADDI;
            {opcodeADDUI,3'bxxx, 1'bx}: tmp = ctrlADDUI;
            {opcodeSLTI, 3'bxxx, 1'bx}: tmp = ctrlSLTI;
            {opcodeSLTUI,3'bxxx, 1'bx}: tmp = ctrlSLTUI;

            {opcodeLW,   3'bxxx, 1'bx}: tmp = ctrlLW;
            {opcodeSW,   3'bxxx, 1'bx}: tmp = ctrlSW;

            {opcodeBEQ,  3'bxxx, 1'b1}: tmp = ctrlBEQ_1;
            {opcodeBEQ,  3'bxxx, 1'b0}: tmp = ctrlBEQ_0;

            {opcodeJ,    3'bxxx, 1'bx}: tmp = ctrlJ;

            default: tmp = ctrlNOP;
        endcase
    end

    assign selAW   = tmp[12];
    assign selD    = tmp[11];
    assign wR      = tmp[10];
    assign selB    = tmp[9:8];
    assign opUAL   = tmp[7:3];
    assign selAddr = tmp[2:1];
    assign wMD     = tmp[0];

endmodule
