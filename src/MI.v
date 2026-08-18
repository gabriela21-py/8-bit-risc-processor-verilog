// MI = memorie ROM cu citire asincrona
// Program NOU (nu Fibonacci): ALU + LW + SW + BEQ + J

module MI #(parameter N=8, W=16)(
    input  [N-1:0]  addr,
    output [W-1:0]  dOut
);

    // valori opcode -> Lab. 3, Tabel 2
    localparam NOP   = 4'd  0; // OPCODE NOP (R-type cu operatieUAL_NOP)
    localparam AND   = 4'd  0;
    localparam OR    = 4'd  0;
    localparam NOR   = 4'd  0;
    localparam ADD   = 4'd  0;
    localparam SUB   = 4'd  0;
    localparam SLT   = 4'd  0;
    localparam SLTU  = 4'd  0;

    localparam ANDI  = 4'd  1;
    localparam ORI   = 4'd  2;
    localparam ADDI  = 4'd  3;
    localparam ADDUI = 4'd  4;
    localparam SLTI  = 4'd  5;
    localparam SLTUI = 4'd  6;
    localparam LW    = 4'd  7;
    localparam SW    = 4'd  8;
    localparam BEQ   = 4'd  9;
    localparam J     = 4'd 10;

    // valori cod operatie UAL -> Lab. 3, Tabel 2
    localparam operatieUAL_NOP  = 3'd0;
    localparam operatieUAL_AND  = 3'd1;
    localparam operatieUAL_OR   = 3'd2;
    localparam operatieUAL_NOR  = 3'd3;
    localparam operatieUAL_ADD  = 3'd4;
    localparam operatieUAL_SUB  = 3'd5;
    localparam operatieUAL_SLT  = 3'd6;
    localparam operatieUAL_SLTU = 3'd7;

    // etichete registri interni
    localparam R0  = 3'd0;    // ZERO
    localparam R1  = 3'd1;    // baza adresa
    localparam R2  = 3'd2;    // a
    localparam R3  = 3'd3;    // b
    localparam R4  = 3'd4;    // sum / rezultat
    localparam R5  = 3'd5;    // diff
    localparam R6  = 3'd6;    // temp (LW)
    localparam R7  = 3'd7;    // flag

    // parametri program (aleși astfel încât să fie ușor de verificat în waveform)
    localparam ADRESA_BAZA = 6'd20; // R1 = 20 (bază)
    localparam OFF_SUM     = 6'd1;  // MD[21] = sum (a+b)
    localparam OFF_DIFF    = 6'd2;  // MD[22] = diff (a-b)
    localparam OFF_REZ     = 6'd3;  // MD[23] = sum+diff = 2a

    localparam A_VAL       = 6'd6;  // a = 6
    localparam B_VAL       = 6'd3;  // b = 3

    // BEQ la instr. 9: PC+1 = 10; ca să ajungem la 12 => offset = +2
    localparam ET_BEQ_OK   = 6'd2;

    // adrese pentru J
    localparam ADR_JOIN    = 12'd12;
    localparam ADR_HALT    = 12'd15;

    // -------------------------
    // Program (index = addrInstr)
    // (0)  NOP
    // (1)  R1 = 20
    // (2)  R2 = 6
    // (3)  R3 = 3
    // (4)  R4 = R2 + R3  (sum)
    // (5)  SW MD[R1+1] = R4   -> MD[21]=9
    // (6)  R5 = R2 - R3  (diff)
    // (7)  SW MD[R1+2] = R5   -> MD[22]=3
    // (8)  LW R6 = MD[R1+1]   -> R6=9
    // (9)  BEQ R6, R4, +2     -> sare la 12 dacă OK
    // (10) ORI R7, R7, 1      -> flag eroare dacă nu a fost egal
    // (11) J 12
    // (12) LW R6 = MD[R1+2]   -> R6=3
    // (13) R4 = R6 + R4       -> R4=12 (2a)
    // (14) SW MD[R1+3] = R4   -> MD[23]=12
    // (15) J 15               -> buclă infinită
    // -------------------------

    // R-type: {opcode(4), rs(3), rt(3), rd(3), funct(3)}
    // I-type: {opcode(4), rs(3), rt(3), imm6(6)}
    // J-type: {opcode(4), addr12(12)}

    localparam INSTRUCTIUNE_0   = {NOP,   9'b0,     operatieUAL_NOP      };

    localparam INSTRUCTIUNE_1   = {ADDUI, R1,  R1,  ADRESA_BAZA          }; // R1 <- R1 + 20 (pleacă din 0)
    localparam INSTRUCTIUNE_2   = {ORI,   R2,  R2,  A_VAL                }; // R2 <- R2 OR 6  (R2 devine 6)
    localparam INSTRUCTIUNE_3   = {ORI,   R3,  R3,  B_VAL                }; // R3 <- R3 OR 3  (R3 devine 3)

    localparam INSTRUCTIUNE_4   = {ADD,   R2,  R3,  R4,  operatieUAL_ADD }; // R4 <- R2 + R3
    localparam INSTRUCTIUNE_5   = {SW,    R1,  R4,  OFF_SUM              }; // MD[R1+1] <- R4

    localparam INSTRUCTIUNE_6   = {SUB,   R2,  R3,  R5,  operatieUAL_SUB }; // R5 <- R2 - R3
    localparam INSTRUCTIUNE_7   = {SW,    R1,  R5,  OFF_DIFF             }; // MD[R1+2] <- R5

    localparam INSTRUCTIUNE_8   = {LW,    R1,  R6,  OFF_SUM              }; // R6 <- MD[R1+1]
    localparam INSTRUCTIUNE_9   = {BEQ,   R6,  R4,  ET_BEQ_OK            }; // dacă R6==R4, sari la 12

    localparam INSTRUCTIUNE_10  = {ORI,   R7,  R7,  6'd1                 }; // flag eroare
    localparam INSTRUCTIUNE_11  = {J,               ADR_JOIN             }; // sari la 12

    localparam INSTRUCTIUNE_12  = {LW,    R1,  R6,  OFF_DIFF             }; // R6 <- MD[R1+2]
    localparam INSTRUCTIUNE_13  = {ADD,   R6,  R4,  R4,  operatieUAL_ADD }; // R4 <- R6 + R4

    localparam INSTRUCTIUNE_14  = {SW,    R1,  R4,  OFF_REZ              }; // MD[R1+3] <- R4
    localparam INSTRUCTIUNE_15  = {J,               ADR_HALT             }; // buclă infinită

    reg [W-1:0] mem_content;

    always @(addr)
        case (addr)
            0:  mem_content = INSTRUCTIUNE_0;
            1:  mem_content = INSTRUCTIUNE_1;
            2:  mem_content = INSTRUCTIUNE_2;
            3:  mem_content = INSTRUCTIUNE_3;
            4:  mem_content = INSTRUCTIUNE_4;
            5:  mem_content = INSTRUCTIUNE_5;
            6:  mem_content = INSTRUCTIUNE_6;
            7:  mem_content = INSTRUCTIUNE_7;
            8:  mem_content = INSTRUCTIUNE_8;
            9:  mem_content = INSTRUCTIUNE_9;
            10: mem_content = INSTRUCTIUNE_10;
            11: mem_content = INSTRUCTIUNE_11;
            12: mem_content = INSTRUCTIUNE_12;
            13: mem_content = INSTRUCTIUNE_13;
            14: mem_content = INSTRUCTIUNE_14;
            15: mem_content = INSTRUCTIUNE_15;
            default: mem_content = INSTRUCTIUNE_0;
        endcase

    assign dOut = mem_content;

endmodule
