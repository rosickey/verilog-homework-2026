// DE1_SoC.v
// HW07 硬件在线实验：档位控制（一个按键、一个数码管、一个 LED）
// 上电数码管显示 0、LED 熄灭；每按一次 KEY0：0 -> 1 -> 2 -> 0
// 档位 1：LED 以 1Hz 闪烁；档位 2：LED 以 2Hz 闪烁；档位 0：LED 熄灭
// 端口名用 HDLBoard 的 DE1-SoC 默认板定义：KEY_N 按下为 0，HEX0_N 低电平点亮
module DE1_SoC (
    input  wire        CLOCK_500Hz,
    input  wire [3:0]  KEY_N,
    output wire [9:0]  LEDR,
    output wire [6:0]  HEX0_N,
    output wire [6:0]  HEX1_N,
    output wire [6:0]  HEX2_N,
    output wire [6:0]  HEX3_N,
    output wire [6:0]  HEX4_N,
    output wire [6:0]  HEX5_N
);

    // 按键同步 + 消抖（KEY_N[0] 按下为 0）
    reg key_s0 = 1'b1;
    reg key_s1 = 1'b1;
    reg key_state = 1'b1;
    reg [15:0] db_cnt = 16'd0;
    localparam integer DB_MAX = 8;

    always @(posedge CLOCK_500Hz) begin
        key_s0 <= KEY_N[0];
        key_s1 <= key_s0;
        if (key_s1 == key_state)
            db_cnt <= 16'd0;
        else if (db_cnt >= DB_MAX - 1) begin
            db_cnt <= 16'd0;
            key_state <= key_s1;
        end else
            db_cnt <= db_cnt + 16'd1;
    end

    // 按下那一拍的单周期脉冲
    reg key_d = 1'b1;
    always @(posedge CLOCK_500Hz)
        key_d <= key_state;
    wire key_press = key_d & ~key_state;

    // 上电复位
    reg por = 1'b1;
    always @(posedge CLOCK_500Hz)
        por <= 1'b0;

    // CD4017：计按键次数，0 -> 1 -> 2 -> 0（q[0] / q[1] / q[2]）
    wire [9:0] q;
    wire cout;
    reg rst_q = 1'b0;
    always @(posedge CLOCK_500Hz)
        rst_q <= |q[9:3];

    cd4017 u_cd4017 (
        CLOCK_500Hz, por | rst_q, ~key_press, cout, q
    );

    // 数码管：BCD = q[2] q[1]，经 CD4511 译码
    wire seg_a, seg_b, seg_c, seg_d, seg_e, seg_f, seg_g;
    cd4511 u_cd4511 (
        1'b0, 1'b0, q[2], q[1], seg_a, seg_b, seg_c, seg_d, seg_e, seg_f, seg_g
    );

    // DE1-SoC 数码管低电平点亮，片段顺序 HEX0_N[0]=a ... HEX0_N[6]=g
    assign HEX0_N = ~{seg_g, seg_f, seg_e, seg_d, seg_c, seg_b, seg_a};
    assign HEX1_N = 7'b1111111;
    assign HEX2_N = 7'b1111111;
    assign HEX3_N = 7'b1111111;
    assign HEX4_N = 7'b1111111;
    assign HEX5_N = 7'b1111111;

    // LED 闪烁：CLK_GEN_O 从 500Hz 分出 1Hz / 2Hz
    // zq 以输入时钟周期数计：500Hz 下 1Hz = 500，2Hz = 250
    wire [31:0] zq = q[2] ? 32'd250 : 32'd500;
    wire led_clk;

    clk_gen_o u_clk_gen_o (
        CLOCK_500Hz, 8'd50, zq, led_clk
    );

    assign LEDR[0] = (q[1] | q[2]) ? led_clk : 1'b0;
    assign LEDR[9:1] = 9'b0;

endmodule
