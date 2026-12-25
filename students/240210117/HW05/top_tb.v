module top_tb;
    reg A, B, C, D;
    wire a, b, c, d, e, f, g;
    integer i;

    cd4511 uut(
        .A(A), .B(B), .C(C), .D(D),
        .a(a), .b(b), .c(c), .d(d), .e(e), .f(f), .g(g)
    );

    initial begin
        $dumpfile("sim.vcd");
        $dumpvars(0, top_tb);

        // Scan all 16 input codes: 0..9 light the digits, 10..15 blank.
        for (i = 0; i < 16; i = i + 1) begin
            {D, C, B, A} = i;
            #20;
        end
        $finish;
    end
endmodule
