`timescale 1ns/1ps

module tb_cd4511;
    reg A0, A1, A2, A3;
    reg LE, BL_n, LT_n;
    wire a, b, c, d, e, f, g;

CD4511 uut(
    A0,
    A1,
    A2,
    A3,
    a,
    b,
    c,
    d,
    e,
    f,
    g,
    LE,
    BL_n,
    LT_n
);

    initial begin
        $dumpfile("cd4511.vcd");
        $dumpvars(0, tb_cd4511);

        LT_n = 1'b1;
        BL_n = 1'b1;
        LE   = 1'b0;
        {A3, A2, A1, A0} = 4'b0000;

        $display("A3 A2 A1 A0 -> a b c d e f g");

        repeat (10) begin
            #10;
            $display("%b %b %b %b -> %b %b %b %b %b %b %b",
                     A3, A2, A1, A0, a, b, c, d, e, f, g);
            {A3, A2, A1, A0} = {A3, A2, A1, A0} + 4'd1;
        end

        #10;
        $finish;
    end
endmodule
