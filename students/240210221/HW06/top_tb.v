`timescale 1ns/1ns

module top_tb;

    reg A;
    reg B;
    reg C;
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

    integer i;

    ls138 u_ls138(A, B, C, G1, G2A, G2B, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, top_tb);

        // 使能有效：依次输入 000～111
        G1 = 1'b1;
        G2A = 1'b0;
        G2B = 1'b0;
        {C, B, A} = 3'b000;

        for (i = 0; i < 8; i = i + 1) begin
            {C, B, A} = i[2:0];
            #20;
        end

        // G1 无效
        G1 = 1'b0;
        #20;

        // G2A 无效
        G1 = 1'b1;
        G2A = 1'b1;
        #20;

        // G2B 无效
        G2A = 1'b0;
        G2B = 1'b1;
        #20;

        #20;
        $finish;
    end

endmodule
