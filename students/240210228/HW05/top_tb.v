`timescale 1ns/1ps

// HW05 测试平台：依次输入 BCD 码 0~9，检查七段译码结果并记录波形。
module top_tb;

    reg A;
    reg B;
    reg C;
    reg D;

    wire a;
    wire b;
    wire c;
    wire d;
    wire e;
    wire f;
    wire g;

    wire [3:0] bcd;
    wire [6:0] seg;

    integer i;
    integer errors;
    reg [6:0] expected [0:9];

    assign bcd = {D, C, B, A};
    assign seg = {a, b, c, d, e, f, g};

    cd4511 u_cd4511(A, B, C, D, a, b, c, d, e, f, g);

    initial begin
        expected[0] = 7'b1111110;
        expected[1] = 7'b0110000;
        expected[2] = 7'b1101101;
        expected[3] = 7'b1111001;
        expected[4] = 7'b0110011;
        expected[5] = 7'b1011011;
        expected[6] = 7'b1011111;
        expected[7] = 7'b1110000;
        expected[8] = 7'b1111111;
        expected[9] = 7'b1111011;

        $dumpfile("HW05.vcd");
        $dumpvars(0, top_tb);

        errors = 0;

        for (i = 0; i < 10; i = i + 1) begin
            {D, C, B, A} = i[3:0];
            #1;

            if (seg !== expected[i]) begin
                $display("FAIL: bcd=%0d seg=%b expected=%b", i, seg, expected[i]);
                errors = errors + 1;
            end

            #19;
        end

        if (errors == 0)
            $display("HW05 TEST PASS: BCD 0~9 decoded correctly");
        else
            $display("HW05 TEST FAIL: %0d error(s)", errors);

        $finish;
    end

    initial begin
        $monitor("time=%0t bcd=%0d seg=%b", $time, bcd, seg);
    end

endmodule
