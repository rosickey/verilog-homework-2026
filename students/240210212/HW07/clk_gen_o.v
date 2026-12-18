
`timescale 1ns / 1ns
module clk_gen_o(clk);
    output reg clk;
    initial begin
        clk = 1'b0;
        forever #10 clk = ~clk;
    end
endmodule

module led_blink(clk, led_fast, led_slow);
    input clk;
    output reg led_fast;
    output reg led_slow;
    reg [3:0] count_f;
    reg [5:0] count_s;
    initial begin
        count_f = 4'd0;
        count_s = 6'd0;
        led_fast = 1'b0;
        led_slow = 1'b0;
    end
    always @(posedge clk) begin
        if(count_f == 4'd4) begin
            led_fast <= ~led_fast;
            count_f <= 4'd0;
        end
        else begin
            count_f <= count_f + 1'd1;
        end
        if(count_s == 6'd49) begin
            led_slow <= ~led_slow;
            count_s <= 6'd0;
        end
        else begin
            count_s <= count_s + 1'd1;
        end
    end
endmodule
