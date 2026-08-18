// BCA.v - Blocul de Calcul al Adresei Instructiunii (Lab 8)

`timescale 1ns / 1ps

module BCA (
    input        clk,
    input        rst,

    input  [7:0]  addrJ,
    input  [7:0]  eticheta,
    input  [1:0]  selAddr,

    output [7:0]  addrInstr,
    output        co
);

    // PC curent
    wire [7:0] pc_q;

    // Adrese candidate
    wire [7:0] addrIncr;
    wire [7:0] addrBeq;

    // Carry-out-uri pentru depasirea spatiului de adresare
    wire coIncr;
    wire coBeq;
    wire coBeq_d;

    // Adresa selectata pentru incarcare in PC
    wire [7:0] pc_next;

    // addrIncr = [PC] + 1
    addW #(.W(8)) addIncr (
        .a(pc_q),
        .b(8'd1),
        .ci(1'b0),
        .s(addrIncr),
        .co(coIncr)
    );

    // addrBeq = addrIncr + eticheta
    addW #(.W(8)) addBeq (
        .a(addrIncr),
        .b(eticheta),
        .ci(1'b0),
        .s(addrBeq),
        .co(coBeq)
    );

    // intarziere 1 ciclu pentru coBeq (sincronizare cu executia BEQ)
    dff_sync dffCoBeq (
        .clk(clk),
        .rst(rst),
        .d(coBeq),
        .q(coBeq_d)
    );

    // co = select intre coIncr si coBeq_d (selAddr[1])
    mux2W #(.W(1)) muxCo (
        .d0(coIncr),
        .d1(coBeq_d),
        .sel(selAddr[1]),
        .y(co)
    );

    // mux adresa pentru PC:
    // selAddr=00 -> 1 (pornire executie)
    // selAddr=01 -> addrIncr
    // selAddr=10 -> addrBeq
    // selAddr=11 -> addrJ
    mux4W #(.W(8)) muxAddr (
        .d0(8'd1),
        .d1(addrIncr),
        .d2(addrBeq),
        .d3(addrJ),
        .sel(selAddr),
        .y(pc_next)
    );

    // Registru PC (rpp) cu reset sincron
    PC_rppW #(.W(8)) PC (
        .clk(clk),
        .rst(rst),
        .d(pc_next),
        .q(pc_q)
    );

    assign addrInstr = pc_q;

endmodule
