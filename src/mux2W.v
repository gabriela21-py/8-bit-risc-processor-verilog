module mux2W #(parameter W = 1) (
    input  [W-1:0] d0,
    input  [W-1:0] d1,
    input          sel,
    output [W-1:0] y
);
    assign y = sel ? d1 : d0;
endmodule
