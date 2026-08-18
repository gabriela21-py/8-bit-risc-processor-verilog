// TOP.v - Arhitectura Harvard (Lab 12)
// TOP instatiaza: MI (ROM), procesorul uP (Lab 11) si MD (RAM).

`timescale 1ns / 1ps

module TOP (
    input        clk,
    input        rst,

    output       co,
    output       ov,
    output       coMI,
    output       z,

    output [7:0]  addrInstr,
    output [15:0] instructiune,

    output [7:0]  dOutR,
    output [7:0]  dInR,
    output [7:0]  outUAL
);

    wire wMD;

    // Memoria de instructiuni (ROM cu citire asincrona)
    MI MI_inst (
        .addr(addrInstr),
        .dOut(instructiune)
    );

    // Procesor MIPS monociclu
    uP uP_inst (
        .clk(clk),
        .rst(rst),
        .instructiune(instructiune),
        .dInR(dInR),
        .addrInstr(addrInstr),
        .outUAL(outUAL),
        .dOutR(dOutR),
        .wMD(wMD),
        .z(z),
        .co(co),
        .ov(ov),
        .coMI(coMI)
    );

    // Memoria de date (RAM: scriere sincrona, citire asincrona)
    MD MD_inst (
        .clk(clk),
        .we(wMD),
        .dIn(dOutR),
        .addr(outUAL),
        .dOut(dInR)
    );

endmodule
