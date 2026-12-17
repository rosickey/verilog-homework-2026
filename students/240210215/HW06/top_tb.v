`timescale 1ns/1ns
// top_tb.v  74LS138 三线—八线译码器测试
module top_tb;
    reg A, B, C;
    reg G1, G2A, G2B;
    wire Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;
    wire [2:0] abc;
    wire [7:0] Y;

    ls138 u_ls138(A, B, C, G1, G2A, G2B, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);

    assign abc = {C, B, A};
    assign Y = {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7};

    integer i;

    initial
    begin
        $dumpfile("top_tb.vcd");
        $dumpvars(0, top_tb);

        // 使能有效：依次输入 000 ~ 111
        G1  = 1'b1;
        G2A = 1'b0;
        G2B = 1'b0;
        {C, B, A} = 3'b000;

        for (i = 0; i < 8; i = i + 1)
        begin
            {C, B, A} = i[2:0];
            #20;
        end

        // G1 无效（G1=0），输出全高
        G1 = 1'b0;
        #20;

        // G2A 无效（G2A=1），输出全高
        G1  = 1'b1;
        G2A = 1'b1;
        #20;

        // G2B 无效（G2B=1），输出全高
        G2A = 1'b0;
        G2B = 1'b1;
        #20;

        #20;
        $finish;
    end

    initial
        $monitor("time=%0t abc=%0d Y=%b", $time, abc, Y);
endmodule
