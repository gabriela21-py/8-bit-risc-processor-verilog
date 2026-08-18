// UD.v - Unitatea de Date (Lab 9)

`timescale 1ns / 1ps

module UD (
    input        clk,
    input        rst,

    input        selAW,
    input        selD,
    input        wR,
    input  [1:0] selB,
    input  [4:0] opUAL,
    input  [1:0] selAddr,

    input  [11:0] instructiune, // conform laboratorului
    input  [7:0]  dInR,

    output [7:0]  addrInstr,
    output [7:0]  outUAL,
    output [7:0]  dOutR,

    output        coMI,
    output        co,
    output        ov,
    output        z
);

    wire [7:0] eticheta;

    // Blocul de Executie
    BE BE_inst (
        .clk(clk),
        .rst(rst),
        .selAW(selAW),
        .selD(selD),
        .wR(wR),
        .selB(selB),
        .opUAL(opUAL),
        .instructiune(instructiune),
        .dInR(dInR),
        .outUal(outUAL),
        .dOutR(dOutR),
        .eticheta(eticheta),
        .z(z),
        .co(co),
        .ov(ov)
    );

    // Blocul de Calcul al Adresei Instructiunii
    BCA BCA_inst (
        .clk(clk),
        .rst(rst),
        .addrJ(instructiune[7:0]),
        .eticheta(eticheta),
        .selAddr(selAddr),
        .addrInstr(addrInstr),
        .co(coMI)
    );

endmodule
