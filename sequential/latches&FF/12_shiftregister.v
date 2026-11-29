//       https://hdlbits.01xz.net/wiki/Exams/2014_q4a

module top_module (
    input clk,
    input w, R, E, L,
    output  reg Q
);
    wire a,b;
    assign a = E?w:Q;
    assign b = L?R:a;
    
    always @(posedge clk) begin
        Q<=b;
        
    end

endmodule
