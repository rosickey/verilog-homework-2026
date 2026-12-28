`timescale 1ns/1ps

// HW06 测试平台：验证 0~7 译码及三个使能端的关闭功能。
module top_tb;

    reg [2:0] sel;
    reg G1;
    reg G2A;
    reg G2B;

    wire Y0;
    wire Y1;
    wire Y2;
    wire Y3;
    wire Y4;
    wire Y5;
    wire Y6;
    wire Y7;

    wire [7:0] y;

    integer i;
    integer errors;
    reg [7:0] expected [0:7];

    assign y = {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0};

    ls138 u_ls138(sel[0], sel[1], sel[2], G1, G2A, G2B,
                  Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);

    initial begin
        expected[0] = 8'b11111110;
        expected[1] = 8'b11111101;
        expected[2] = 8'b11111011;
        expected[3] = 8'b11110111;
        expected[4] = 8'b11101111;
        expected[5] = 8'b11011111;
        expected[6] = 8'b10111111;
        expected[7] = 8'b01111111;

        $dumpfile("HW06.vcd");
        $dumpvars(0, top_tb);

        errors = 0;
        G1 = 1'b1;
        G2A = 1'b0;
        G2B = 1'b0;

        for (i = 0; i < 8; i = i + 1) begin
            sel = i[2:0];
            #1;

            if (y !== expected[i]) begin
                $display("FAIL: sel=%0d y=%b expected=%b", i, y, expected[i]);
                errors = errors + 1;
            end

            #19;
        end

        // G1 无效：所有输出应为高电平。
        G1 = 1'b0;
        #20;
        if (y !== 8'b11111111) begin
            $display("FAIL: G1=0 y=%b", y);
            errors = errors + 1;
        end

        // G2A 无效：所有输出应为高电平。
        G1 = 1'b1;
        G2A = 1'b1;
        #20;
        if (y !== 8'b11111111) begin
            $display("FAIL: G2A=1 y=%b", y);
            errors = errors + 1;
        end

        // G2B 无效：所有输出应为高电平。
        G2A = 1'b0;
        G2B = 1'b1;
        #20;
        if (y !== 8'b11111111) begin
            $display("FAIL: G2B=1 y=%b", y);
            errors = errors + 1;
        end

        G2B = 1'b0;
        #20;

        if (errors == 0)
            $display("HW06 TEST PASS: 74LS138 decode and enable checks passed");
        else
            $display("HW06 TEST FAIL: %0d error(s)", errors);

        $finish;
    end

    initial begin
        $monitor("time=%0t sel=%0d G1=%b G2A=%b G2B=%b y=%b",
                 $time, sel, G1, G2A, G2B, y);
    end

endmodule
