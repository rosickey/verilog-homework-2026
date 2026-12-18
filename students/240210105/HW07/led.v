module led_blink(
    output reg led_fast,
    output reg led_slow
);
    reg [3:0] cnt_fast;
    reg [5:0] cnt_slow;
    wire clk;

    clk_gen u_clk(.clk(clk));

    initial begin
        cnt_fast  = 4'd0;
        cnt_slow  = 6'd0;
        led_fast  = 1'b0;
        led_slow  = 1'b0;
    end

    // 快闪LED
    always @(posedge clk) begin
        if(cnt_fast == 4'd9) begin
            cnt_fast <= 4'd0;
            led_fast <= ~led_fast;
        end
        else begin
            cnt_fast <= cnt_fast + 4'd1;
        end
    end

    // 慢闪LED
    always @(posedge clk) begin
        if(cnt_slow == 6'd19) begin
            cnt_slow <= 6'd0;
            led_slow <= ~led_slow;
        end
        else begin
            cnt_slow <= cnt_slow + 6'd1;
        end
    end
endmodule

