//  https://hdlbits.01xz.net/wiki/Mt2015_lfsr

module top_module (
	input [2:0] SW,      // R
	input [1:0] KEY,     // L and clk
	output [2:0] LEDR);  // Q
    wire w;
    assign w = LEDR[1]^LEDR[2];
    sub inst1(.clk(KEY[0]),.r(SW[0]),.L(KEY[1]),.a(LEDR[2]),.Q(LEDR[0]));
    sub inst2(.clk(KEY[0]),.r(SW[1]),.L(KEY[1]),.a(LEDR[0]),.Q(LEDR[1]));
    sub inst3(.clk(KEY[0]),.r(SW[2]),.L(KEY[1]),.a(w),.Q(LEDR[2]));
    


endmodule

module sub(input clk,r,L,a,output reg Q);
    always @(posedge clk) begin
        Q<= L?r:a;
    end
endmodule
