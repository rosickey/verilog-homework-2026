module led_blink(clk, LED_fast, LED_slow);
    input  wire clk;
    output reg  LED_fast;
    output reg  LED_slow;
    reg [2:0] cnt_fast;
    reg [3:0] cnt_slow;
    always @(posedge clk)
    begin
        if (cnt_fast == 3'd4)
    begin
            cnt_fast <= 3'd0;
            LED_fast <= ~LED_fast;
        end else begin
            cnt_fast <= cnt_fast + 1'b1;
        end
    end
    always @(posedge clk) begin
        if (cnt_slow == 4'd9) begin
            cnt_slow <= 4'd0;
            LED_slow <= ~LED_slow;
        end else begin
            cnt_slow <= cnt_slow + 1'b1;
        end
    end

    	initial
	begin
        cnt_fast = 0;
        cnt_slow = 0;
        LED_fast = 0;
        LED_slow = 0;
    end
endmodule
