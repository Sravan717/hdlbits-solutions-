//   https://hdlbits.01xz.net/wiki/Conwaylife


module top_module(
    input clk,
    input load,
    input [255:0] data,
    output reg [255:0]   q ); 
    reg [3:0] neigh [0:255];
    
    
    always @(posedge clk) begin
        if(load)
            q<=data;
        else begin
             for(integer i=0;i<16; i=i+1) begin
            for (integer j=0;j<16;j=j+1)begin
                case(neigh[16*i+j])
                    4'd2: q[16*i+j]<=q[16*i+j];
                    4'd3: q[16*i+j]<=1;
                    default: q[16*i+j]<=0;
                   
                    
                endcase
            end      
            
        end
                
            
        end
    end
    always @(*) begin
        for(integer i=0;i<16; i=i+1) begin
            for (integer j=0;j<16;j=j+1)begin
                neigh[16*i+j] =  q[16*((15+i)%16) + (15+j)%16] +  q[16*((15+i)%16)+j]    +  q[16*((15+i)%16) + (1+j)%16]+  // upper neighbours
                 q[16*i + (15+j)%16]                                           + q[16*i + (1+j)%16]+              //  left and right neighbours
                q[16*((1+i)%16) + (15+j)%16] +  q[16*((1+i)%16)+j]    +  q[16*((1+i)%16) + (1+j)%16];  // dowm neighbours   
                              
            end      
            
        end
    end

endmodule
