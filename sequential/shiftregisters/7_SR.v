// https://hdlbits.01xz.net/wiki/Exams/m2014_q4k

module top_module (
    input clk,
    input resetn,   // synchronous reset
    input in,
    output out);
    reg [3:0] q;
    always @(posedge clk)begin
        if(!resetn) begin
            q<=0;
        end
        else begin
            q <= {q[2:0],in};
        end        
    end
    assign out = q[3];
endmodule
