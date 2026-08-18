// RF8x8.v - Fisier de registri: 8 registri x 8 biti, 2 porturi de citire, 1 port de scriere
// R0 este mentinut constant 0 (scrierea in R0 este ignorata).

`timescale 1ns / 1ps

module RF8x8 (
    input        clk,
    input        rst,

    input  [2:0] ra,
    input  [2:0] rb,
    input  [2:0] wa,
    input  [7:0] wd,
    input        we,

    output [7:0] qa,
    output [7:0] qb
);

    reg [7:0] regs [0:7];
    integer i;

    always @(posedge clk) begin
        if (rst) begin
            for (i = 0; i < 8; i = i + 1)
                regs[i] <= 8'b0;
        end else begin
            if (we && (wa != 3'd0))
                regs[wa] <= wd;
        end

        // mentine R0 = 0
        regs[0] <= 8'b0;
    end

    // citire asincrona
    assign qa = (ra == 3'd0) ? 8'b0 : regs[ra];
    assign qb = (rb == 3'd0) ? 8'b0 : regs[rb];

endmodule
