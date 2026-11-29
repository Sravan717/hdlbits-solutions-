//       https://hdlbits.01xz.net/wiki/Exams/ece241_2014_q4

module top_module (
    input clk,
    input x,
    output z
); 
    reg a,b,c;
    wire p,q,r;
    assign p = x^a;
    assign q = x&(~b);
    assign r = x|(~c);
    always @(posedge clk)begin
        a<=p;
        b<=q;
        c<=r;
    end
    assign z = ~(a|b|c);
endmodule
