module clk_gen_o(
    input clk,
    input key,
    input q3,
    output reg rst = 1'b0,
    output reg press = 1'b0,
    output reg c1 = 1'b0,
    output reg c2 = 1'b0
);
    reg [2:0] por = 3'd0;
    reg [8:0] cnt = 9'd0;
    reg kp = 1'b1;

    always @(posedge clk) begin
        por <= (por == 3'd7) ? 3'd7 : por + 3'd1;
        rst <= (por != 3'd7) | q3;

        kp <= key;
        press <= kp & ~key;

        cnt <= (cnt == 9'd249) ? 9'd0 : cnt + 9'd1;
        if (cnt == 9'd249) c1 <= ~c1;
        if (cnt == 9'd124 || cnt == 9'd249) c2 <= ~c2;
   
 end
endmodule
