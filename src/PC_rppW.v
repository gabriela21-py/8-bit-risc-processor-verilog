module PC_rppW #(parameter W = 8) (
    input              clk,
    input              rst,
    input  [W-1:0]     d,
    output reg [W-1:0] q
);
    always @(posedge clk) begin
        if (rst) q <= {W{1'b0}};
        else     q <= d;
    end
endmodule
