// MD = memorie RAM Single Port, scriere sincrona, citire  asincrona	  

module MD #(parameter N = 8, W = 8)
(
	input                clk,      
	input                 we,      
	input [W-1:0]        dIn,      
	input [N-1:0]       addr,	  
	output [W-1:0]      dOut	
);

localparam SIZE = 2**N;                 
reg [W-1:0] mem_content [SIZE-1:0];
     
integer i;
    initial 
        for (i=0; i<SIZE; i = i+1)
            mem_content[i] = {W{1'b0}};

always@(posedge clk)
    if(we) mem_content[addr] <= dIn;   // scriere sincrona   

assign     dOut = mem_content[addr];   // citire asincrona 
  
endmodule
