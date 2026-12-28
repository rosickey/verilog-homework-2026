module clk_gen_o(clk, key_n, key_pulse, blink_1hz, blink_2hz);
    input clk, key_n;
    output key_pulse, blink_1hz, blink_2hz;
    reg [7:0] div; reg b1, b2; reg k0, k1, ks, kd; reg [2:0] db;
    initial begin div=0; b1=0; b2=0; k0=1; k1=1; ks=1; kd=1; db=0; end
    always @(posedge clk) begin
        div <= (div == 8'd249) ? 8'd0 : div + 8'd1;
        if (div == 8'd124) b2 <= ~b2;
        if (div == 8'd249) begin b1 <= ~b1; b2 <= ~b2; end
    end
    always @(posedge clk) begin
        k0 <= key_n; k1 <= k0; kd <= ks;
        if (k1 == ks) db <= 0;
        else if (db == 3'd7) begin ks <= k1; db <= 0; end
        else db <= db + 3'd1;
    end
    assign {blink_1hz, blink_2hz} = {b1, b2};
    assign key_pulse = kd & ~ks;
endmodule
