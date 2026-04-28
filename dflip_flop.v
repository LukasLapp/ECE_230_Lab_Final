module dflip_flop(
    input D, clk, reset, en,
    output reg Q
    );
    
    initial begin
        Q <= 0;
    end
    
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            Q <= 1'b0;
        end else if (en) begin
            Q <= D;
        end
    end
endmodule
