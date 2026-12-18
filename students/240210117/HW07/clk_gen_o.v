module clk_gen(clk);
output reg clk;
initial
begin
    clk = 0;
    forever #10 clk = ~clk;
end
endmodule

module led_blink(clk, led_fast, led_slow);
input clk;
output reg led_fast;
output reg led_slow;
reg [2:0] cnt_fast;
reg [5:0] cnt_slow;

initial
begin
    cnt_fast = 0;
    cnt_slow = 0;
    led_fast = 0;
    led_slow = 0;
end

always @(posedge clk)
begin
    if (cnt_fast == 3'd4)
    begin
        cnt_fast <= 3'd0;
        led_fast <= ~led_fast;
    end
    else
        cnt_fast <= cnt_fast + 1'b1;

    if (cnt_slow == 6'd49)
    begin
        cnt_slow <= 6'd0;
        led_slow <= ~led_slow;
    end
    else
        cnt_slow <= cnt_slow + 1'b1;
end
endmodule
