// UAL.v - Unitate Aritmetico-Logica (8 biti)
// opUAL este codul de 5 biti generat de UC (Lab 10).

`timescale 1ns / 1ps

module UAL (
    input  [7:0]  a,
    input  [7:0]  b,
    input  [4:0]  opUAL,
    output reg [7:0] y,
    output reg    co,
    output reg    ov,
    output        z
);

    wire signed [7:0] as = a;
    wire signed [7:0] bs = b;

    reg [8:0] tmp;

    always @(*) begin
        // valori implicite
        y  = 8'b0;
        co = 1'b0;
        ov = 1'b0;
        tmp = 9'b0;

        case (opUAL)
            5'b00000: begin // AND
                y = a & b;
            end
            5'b00001: begin // OR
                y = a | b;
            end
            5'b01100: begin // NOR
                y = ~(a | b);
            end

            5'b00010: begin // ADD
                tmp = {1'b0, a} + {1'b0, b};
                y   = tmp[7:0];
                co  = tmp[8];
                ov  = (as[7] == bs[7]) && (y[7] != as[7]);
            end

            5'b00110: begin // SUB  (a - b)
                // implementare cu adunare pe complement fata de 2: a + (~b) + 1
                tmp = {1'b0, a} + {1'b0, (~b)} + 9'd1;
                y   = tmp[7:0];
                co  = tmp[8]; // 1 => fara imprumut (no borrow)
                ov  = (as[7] != bs[7]) && (y[7] != as[7]);
            end

            5'b10111: begin // SLT (cu semn)
                y = (as < bs) ? 8'd1 : 8'd0;
            end

            5'b00111: begin // SLTU (fara semn)
                y = (a < b) ? 8'd1 : 8'd0;
            end

            default: begin
                y = 8'b0;
            end
        endcase
    end

    assign z = (y == 8'b0);

endmodule
