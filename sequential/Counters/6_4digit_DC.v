//  https://hdlbits.01xz.net/wiki/Countbcd

module top_module (
    input clk,
    input reset,   // Synchronous active-high reset
    output [3:1] ena,
    output [15:0] q);
    
    decadecount unit(.clk(clk),.reset(reset),.ena(1),.q(q[3:0]));
    decadecount tens(.clk(clk),.reset(reset),.ena(ena[1]),.q(q[7:4]));
    decadecount hundereds(.clk(clk),.reset(reset),.ena(ena[2]),.q(q[11:8]));
    decadecount thousands(.clk(clk),.reset(reset),.ena(ena[3]),.q(q[15:12]));
    
     assign ena[1] = q[3:0] == 4'd9;
    assign ena[2] = (q[7:4] == 4'd9)&ena[1];
    assign ena[3] = (q[11:8] == 4'd9)&ena[2];
    

endmodule

module decadecount(input clk, input reset,input ena ,output reg [3:0] q);
    always @(posedge clk)begin
        if(reset)    
        q<=0;
        else if(ena)
        q<= (q==9)?0:q+1; 
    end
   
    
endmodule
