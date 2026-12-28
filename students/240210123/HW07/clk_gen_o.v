module clk_gen_o(CLOCK_50, CLK_1HZ, CLK_2HZ);
    input CLOCK_50;
    output CLK_1HZ;
    output CLK_2HZ;

    parameter HALF = 26'd1_250_000;

    reg [25:0] cnt;

    always @(posedge CLOCK_50)
    begin
        if(cnt == (HALF + HALF - 26'd1))
            cnt <= 26'd0;
        else
            cnt <= cnt + 26'd1;
    end

    assign CLK_1HZ = (cnt < HALF);
    assign CLK_2HZ = (cnt < (HALF >> 1)) |
                     ((cnt >= HALF) & (cnt < HALF + (HALF >> 1)));

    initial
        cnt = 26'd0;
endmodule