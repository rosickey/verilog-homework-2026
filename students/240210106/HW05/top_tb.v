`timescale 1ns/1ps

module top_tb;
    reg A, B, C, D;
    wire a, b, c, d, e, f, g;

    integer i;

    cd4511 uut(A, B, C, D, a, b, c, d, e, f, g);

    initial begin
        A = 0;
        B = 0;
        C = 0;
        D = 0;

        for (i = 0; i < 16; i = i + 1) begin
            {D, C, B, A} = i[3:0];
            #10;
            $display("D=%b C=%b B=%b A=%b  a=%b b=%b c=%b d=%b e=%b f=%b g=%b",
                     D, C, B, A, a, b, c, d, e, f, g);
        end

        $finish;
    end

    initial begin
        $dumpfile("done.vcd");
        $dumpvars(0, top_tb);
    end
endmodule
