`timescale 1ns / 1ps
module clk_gen_o(clk, rst, clk_1hz, clk_2hz);
    input clk, rst;
    output clk_1hz, clk_2hz;
    reg clk_1hz, clk_2hz;
    parameter CNT_1HZ = 24999999;
    parameter CNT_2HZ = 12499999;
    reg [24:0] cnt1;
    reg [23:0] cnt2;

    initial
    begin
        cnt1 = 25'd0;
        cnt2 = 24'd0;
        clk_1hz = 1'b0;
        clk_2hz = 1'b0;
    end

    always @(posedge clk or posedge rst)
    begin
        if (rst)
        begin
            cnt1 <= 25'd0;
            clk_1hz <= 1'b0;
        end
        else if (cnt1 == CNT_1HZ)
        begin
            cnt1 <= 25'd0;
            clk_1hz <= ~clk_1hz;
        end
        else
            cnt1 <= cnt1 + 1'b1;
    end

    always @(posedge clk or posedge rst)
    begin
        if (rst)
        begin
            cnt2 <= 24'd0;
            clk_2hz <= 1'b0;
        end
        else if (cnt2 == CNT_2HZ)
        begin
            cnt2 <= 24'd0;
            clk_2hz <= ~clk_2hz;
        end
        else
            cnt2 <= cnt2 + 1'b1;
    end
endmodule