// uP.v - Procesor MIPS monociclu (Lab 11)
// Conform arhitecturii: UC + UD.

`timescale 1ns / 1ps

module uP (
    input        clk,
    input        rst,

    input  [15:0] instructiune,

    input  [7:0]  dInR,

    output [7:0]  addrInstr,
    output [7:0]  outUAL,
    output [7:0]  dOutR,
    output        wMD,

    output        z,
    output        co,
    output        ov,
    output        coMI
);

    // Campuri instructiune
    wire [3:0] opcode       = instructiune[15:12];
    wire [2:0] operatieUAL  = instructiune[2:0];

    // Semnale de control
    wire       selAW;
    wire       selD;
    wire       wR;
    wire [1:0] selB;
    wire [4:0] opUAL;
    wire [1:0] selAddr;

    // Unitatea de Control (Lab 10)
    UC UC_inst (
        .opcode(opcode),
        .operatieUAL(operatieUAL),
        .z(z),
        .selAW(selAW),
        .selD(selD),
        .wR(wR),
        .selB(selB),
        .opUAL(opUAL),
        .selAddr(selAddr),
        .wMD(wMD)
    );

    // Unitatea de Date (Lab 9)
    UD UD_inst (
        .clk(clk),
        .rst(rst),
        .selAW(selAW),
        .selD(selD),
        .wR(wR),
        .selB(selB),
        .opUAL(opUAL),
        .selAddr(selAddr),
        .instructiune(instructiune[11:0]),
        .dInR(dInR),
        .addrInstr(addrInstr),
        .outUAL(outUAL),
        .dOutR(dOutR),
        .coMI(coMI),
        .co(co),
        .ov(ov),
        .z(z)
    );

endmodule
