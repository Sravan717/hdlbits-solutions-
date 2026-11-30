// https://hdlbits.01xz.net/wiki/Count_clock

module top_module(
    input clk,
    input reset,
    input ena,
    output reg pm,
    output reg [7:0] hh,
    output [7:0] mm,
    output [7:0] ss); 
    wire ena1,ena2,ena3,ena4;

    assign ena1 = ena&(ss[3:0] ==4'd9);  
    assign ena2  = (ena1)&(ss[7:4] ==4'd5);
    assign ena3 =  ena2&(mm[3:0]==4'd9);
    assign ena4 =  ena3&(mm[7:4]==4'd5);
    bcd inst1(.clk(clk),.reset(reset),.ena(ena),.roll(4'd9),.q(ss[3:0]));// unit digit of seconds
    bcd inst2(.clk(clk),.reset(reset),.ena(ena1),.roll(4'd5),.q(ss[7:4]));//tens of seconds
    bcd inst3(.clk(clk),.reset(reset),.ena(ena2),.roll(4'd9),.q(mm[3:0]));// units of minutes
    bcd inst4(.clk(clk),.reset(reset),.ena(ena3),.roll(4'd5),.q(mm[7:4]));// tens of minutes
    always@(posedge clk)begin
        if(reset)begin
            hh<= 8'h12;
            pm <=0;
        end
        else begin
            if(hh[7:4]==0 && ena4)begin
                hh[3:0] <= (hh[3:0]==9)?0:hh[3:0]+1;
                hh[7:4] <= (hh[3:0]==9)?1:0;
            end
            else if(hh[7:4]==1 && ena4)begin
                hh[3:0] <= (hh[3:0]==2)?1:hh[3:0]+1;
                hh[7:4] <=  (hh[3:0]==2)?0:1;
                pm <=   (hh[3:0]==1)?~pm:pm;
            end
            
        end
            
    end
    
    
endmodule

module bcd(input clk,reset,ena,input [3:0] roll,output reg [3:0] q);
    always@(posedge clk)begin
        if(reset)
        q<=0;
    else if(ena)
        q<= (q==roll)?0:q+1'd1;
    end
    
endmodule
  
    
