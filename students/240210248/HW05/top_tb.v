// top_tb.v
// 测试程序：BCD 输入依次取 0~9，观察七段数码管译码输出
`timescale 1ns/1ps

module top_tb;

    reg  [3:0] bcd;                     // BCD 输入 {D,C,B,A}
    wire       a, b, c, d, e, f, g;     // 七段输出
    wire [6:0] seg;                     // 七段输出拼接，便于整体观察

    cd4511 u_cd4511(bcd[0], bcd[1], bcd[2], bcd[3], a, b, c, d, e, f, g);

    assign seg = {a, b, c, d, e, f, g};

    initial begin                       // 波形文件，供 GTKWave 查看
        $dumpfile("top_tb.vcd");
        $dumpvars(0, top_tb);
    end

    initial begin
        bcd = 4'd0; #20;
        bcd = 4'd1; #20;
        bcd = 4'd2; #20;
        bcd = 4'd3; #20;
        bcd = 4'd4; #20;
        bcd = 4'd5; #20;
        bcd = 4'd6; #20;
        bcd = 4'd7; #20;
        bcd = 4'd8; #20;
        bcd = 4'd9; #20;
        bcd = 4'd15; #20;               // 无效 BCD，验证 default 熄灭
        #20 $finish;
    end

endmodule
