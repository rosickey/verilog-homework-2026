`timescale 1ns / 1ps

module tb_decode4_7;
    reg A0, A1, A2, A3;
    wire a, b, c, d, e, f, g;

    decode4_7 uut (
        .A0(A0),
        .A1(A1),
        .A2(A2),
        .A3(A3),
        .a(a),
        .b(b),
        .c(c),
        .d(d),
        .e(e),
        .f(f),
        .g(g)
    );

    wire [6:0] seg_out;
    assign seg_out = {a, b, c, d, e, f, g};

    initial begin
        $dumpfile("tb_decode4_7.vcd");
        $dumpvars(0, tb_decode4_7);

        A3 = 0; A2 = 0; A1 = 0; A0 = 0;

        $display("Time A3A2A1A0 Output");
        $monitor("%0t %b%b%b%b %b", $time, A3, A2, A1, A0, seg_out);

        #10 {A3, A2, A1, A0} = 4'b0000;
        #10 {A3, A2, A1, A0} = 4'b0001;
        #10 {A3, A2, A1, A0} = 4'b0010;
        #10 {A3, A2, A1, A0} = 4'b0011;
        #10 {A3, A2, A1, A0} = 4'b0100;
        #10 {A3, A2, A1, A0} = 4'b0101;
        #10 {A3, A2, A1, A0} = 4'b0110;
        #10 {A3, A2, A1, A0} = 4'b0111;
        #10 {A3, A2, A1, A0} = 4'b1000;
        #10 {A3, A2, A1, A0} = 4'b1001;
        #10 {A3, A2, A1, A0} = 4'b1010;
        #10 {A3, A2, A1, A0} = 4'b1111;

        #10 $finish;
    end
endmodule