// https://hdlbits.01xz.net/wiki/Exams/2014_q4b

module top_module (
    input [3:0] SW,
    input [3:0] KEY,
    output [3:0] LEDR
); //
    MUXDFF inst1(.clk(KEY[0]),.E(KEY[1]),.R(SW[3]),.L(KEY[2]),.in1(KEY[3]),.q(LEDR[3]));
    MUXDFF inst2(.clk(KEY[0]),.E(KEY[1]),.R(SW[2]),.L(KEY[2]),.in1(LEDR[3]),.q(LEDR[2]));
    MUXDFF inst3(.clk(KEY[0]),.E(KEY[1]),.R(SW[1]),.L(KEY[2]),.in1(LEDR[2]),.q(LEDR[1]));
    MUXDFF inst4(.clk(KEY[0]),.E(KEY[1]),.R(SW[0]),.L(KEY[2]),.in1(LEDR[1]),.q(LEDR[0]));
           
                  

endmodule

module MUXDFF (input clk,E,R,L,in1,output reg q);
    wire k,d;
    assign k = E?in1:q;
    assign d = L?R:k;
    always @(posedge clk) begin
        q <= d;       
    end

endmodule
