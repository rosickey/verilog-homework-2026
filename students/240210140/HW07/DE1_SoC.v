`timescale 1ns/1ps

// DE1_SoC.v
// HW07 综合测试：一个按键、一个数码管、一个 LED
// 每按一次按键，数码管在 0→1→2→0 循环换档
// 档位 0：LED 熄灭；档位 1：LED 以 1 Hz（周期 1 s）闪烁；档位 2：LED 以 2 Hz（周期 500 ms）闪烁
module DE1_SoC(CLOCK_50, SW, KEY, LEDR, HEX0, HEX1, HEX2, HEX3, HEX4, HEX5);
    input CLOCK_50;
    input [9:0] SW;
    input [3:0] KEY;
    output [9:0] LEDR;
    output [6:0] HEX0;
    output [6:0] HEX1;
    output [6:0] HEX2;
    output [6:0] HEX3;
    output [6:0] HEX4;
    output [6:0] HEX5;

    wire clk;                    // 10 kHz 采样时钟，用于按键同步与消抖
    wire blink1;                 // 1 Hz 闪烁时钟
    wire blink2;                 // 2 Hz 闪烁时钟
    reg  key_sync0, key_sync1;   // 按键两级同步
    reg  key_stable;             // 消抖后的按键电平，低电平表示按下
    reg  key_stable_d;           // 消抖电平打一拍
    reg  [6:0] key_cnt;          // 松开消抖计数，10 ms
    wire key_press;              // 每按一次产生一个采样周期的脉冲
    wire [9:0] q;                // 档位计数器输出（独热码）
    wire cout;                   // 计数器进位，本实验不用
    wire count_reset;            // 计到 3 立即清零，实现三档循环
    wire a, b, c, d, e, f, g;    // 数码管段选
    reg  led;                    // LED 驱动
    reg  rst;                    // 上电复位

    // 上电复位：上电 100 ns 后给一个复位脉冲，再释放
    initial
    begin
        rst = 1'b0;
        #100 rst = 1'b1;
        #100 rst = 1'b0;
    end

    // 可编程激励源：10 kHz 采样时钟（周期 100 us）
    clk_gen_o #(100_000, 50_000) u_clk(clk);

    // 可编程激励源：1 Hz 闪烁时钟（周期 1 s）
    clk_gen_o #(1_000_000_000, 500_000_000) u_blink1(blink1);

    // 可编程激励源：2 Hz 闪烁时钟（周期 500 ms）
    clk_gen_o #(500_000_000, 250_000_000) u_blink2(blink2);

    // 按键两级同步，消除亚稳态
    always@(posedge clk or posedge rst)
    begin
        if(rst)
        begin
            key_sync0 <= 1'b1;
            key_sync1 <= 1'b1;
        end
        else
        begin
            key_sync0 <= KEY[0];
            key_sync1 <= key_sync0;
        end
    end

    // 消抖：按下立即响应（快按也不会漏），松开需稳定 10 ms
    always@(posedge clk or posedge rst)
    begin
        if(rst)
        begin
            key_stable <= 1'b1;
            key_cnt <= 7'd0;
        end
        else if(!key_sync1)
        begin
            key_stable <= 1'b0;
            key_cnt <= 7'd0;
        end
        else if(!key_stable)
        begin
            if(key_cnt == 7'd99)
            begin
                key_stable <= 1'b1;
                key_cnt <= 7'd0;
            end
            else
                key_cnt <= key_cnt + 1'b1;
        end
        else
            key_cnt <= 7'd0;
    end

    // 按下（1→0）时取一个脉冲，保证一次按键只换一档
    always@(posedge clk or posedge rst)
    begin
        if(rst)
            key_stable_d <= 1'b1;
        else
            key_stable_d <= key_stable;
    end

    assign key_press = key_stable_d & ~key_stable;

    // 计数器：每次按键加一，计到 3 立即异步清零，得到 0→1→2→0
    assign count_reset = rst | q[3];

    cd4017 u_cd4017(key_press, count_reset, 1'b0, cout, q);

    // 档位 1 → 0001，档位 2 → 0010（A 为最低位）
    cd4511 u_cd4511(q[1], q[2], 1'b0, 1'b0, a, b, c, d, e, f, g);

    // 数码管低电平点亮：bit0 = a，bit6 = g
    assign HEX0 = ~{g, f, e, d, c, b, a};
    assign HEX1 = 7'b1111111;
    assign HEX2 = 7'b1111111;
    assign HEX3 = 7'b1111111;
    assign HEX4 = 7'b1111111;
    assign HEX5 = 7'b1111111;

    // 档位 0 熄灭，档位 1 用 1 Hz 闪烁，档位 2 用 2 Hz 闪烁
    always@(*)
    begin
        case({q[2], q[1]})
            2'b01: led = blink1;
            2'b10: led = blink2;
            default: led = 1'b0;
        endcase
    end

    assign LEDR = {9'b000000000, led};
endmodule
