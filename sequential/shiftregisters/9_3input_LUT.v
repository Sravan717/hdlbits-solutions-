// https://hdlbits.01xz.net/wiki/Exams/ece241_2013_q12

module top_module (
    input clk,
    input enable,
    input S,
    input A, B, C,
    output Z ); 
    reg [7:0] q;
    wire [7:0] q_next;
    assign q_next = {q[6:0],S};
    always @(posedge clk) begin
        if(enable)
            q<=q_next;    
    end
    assign Z = q[{A,B,C}];
endmodule
