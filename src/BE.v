// BE.v - Blocul de Executie (Lab 7/9)
// - RF 8x8, R0=0
// - Extensie imediat (zero/sign)
// - MUX-uri pentru AW, B si D
// - UAL 8 biti cu semnale z, co, ov

`timescale 1ns / 1ps

module BE (
    input        clk,
    input        rst,

    input        selAW,
    input        selD,
    input        wR,
    input  [1:0] selB,
    input  [4:0] opUAL,

    input  [11:0] instructiune,
    input  [7:0]  dInR,

    output [7:0]  outUal,
    output [7:0]  dOutR,
    output [7:0]  eticheta,

    output        z,
    output        co,
    output        ov
);

    // Campuri instructiune (12 biti)
    wire [2:0] aRA = instructiune[11:9]; // rs
    wire [2:0] aRB = instructiune[8:6];  // rt
    wire [2:0] aRD = instructiune[5:3];  // rd
    wire [5:0] imm6 = instructiune[5:0];

    // Extensii imediat
    wire [7:0] imm_zext = {2'b00, imm6};
    wire [7:0] imm_sext = {{2{imm6[5]}}, imm6};

    // Eticheta pentru BEQ (semn-extinsa)
    assign eticheta = imm_sext;

    // Selectie adresa de scriere
    wire [2:0] aW = selAW ? aRD : aRB;

    // Registri
    wire [7:0] qA;
    wire [7:0] qB;

    // Date catre Memoria de Date (SW): continutul lui rt
    assign dOutR = qB;

    // Selectie operand B pentru UAL
    reg [7:0] opB;
    always @(*) begin
        case (selB)
            2'b00: opB = 8'b0;
            2'b01: opB = qB;
            2'b10: opB = imm_zext;
            2'b11: opB = imm_sext;
            default: opB = 8'b0;
        endcase
    end

    // UAL
    UAL ual_inst (
        .a(aRA == 3'd0 ? 8'b0 : qA),
        .b(opB),
        .opUAL(opUAL),
        .y(outUal),
        .co(co),
        .ov(ov),
        .z(z)
    );

    // Selectie data de scriere in registri: UAL vs Memorie de Date
    wire [7:0] dW = selD ? outUal : dInR;

    // RF
    RF8x8 rf_inst (
        .clk(clk),
        .rst(rst),
        .ra(aRA),
        .rb(aRB),
        .wa(aW),
        .wd(dW),
        .we(wR),
        .qa(qA),
        .qb(qB)
    );

endmodule
