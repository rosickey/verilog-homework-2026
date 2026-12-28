`timescale 1ns/1ps

module top_tb;
    reg [2:0] sel;
    reg G1, G2A, G2B;
    wire A, B, C;
    wire Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;
    wire [7:0] y;
    integer i;

    assign {C, B, A} = sel;
    _74ls138 u_138(A, B, C, G1, G2A, G2B, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);
    assign y = {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0};

    initial
    begin
        $dumpfile("hw06.vcd");
        $dumpvars(0, top_tb);
        $monitor("G1=%b G2A=%b G2B=%b CBA=%b Y=%b", G1, G2A, G2B, sel, y);
        {G1, G2A, G2B} = 3'b100;
        for (i = 0; i < 8; i = i + 1)
        begin
            sel = i[2:0];
            #100;
        end

        // Hold the address fixed and disable each input in turn.
        {G1, G2A, G2B} = 3'b000;
        #100;
        {G1, G2A, G2B} = 3'b110;
        #100;
        {G1, G2A, G2B} = 3'b101;
        #100;
        {G1, G2A, G2B} = 3'b100;
        #100;
        $finish;
    end
endmodule
