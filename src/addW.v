// addW.v - sumator pe W biti, folosit cu W=8
module addW #(parameter W = 8) (
    input  [W-1:0] a,
    input  [W-1:0] b,
    input          ci,
    output [W-1:0] s,
    output         co
);
    assign {co, s} = a + b + ci;
endmodule
