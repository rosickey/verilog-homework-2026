module top_tb;

    reg [3:0] bcd;
    wire a;
    wire b;
    wire c;
    wire d;
    wire e;
    wire f;
    wire g;
    wire [6:0] seg;

    assign seg = {a, b, c, d, e, f, g};

    cd4511 u1 (bcd[0], bcd[1], bcd[2], bcd[3], a, b, c, d, e, f, g);

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, top_tb);
        $monitor("%0d  %b", bcd, seg);
        bcd = 0;
        #100;
        bcd = 1;
        #100;
        bcd = 2;
        #100;
        bcd = 3;
        #100;
        bcd = 4;
        #100;
        bcd = 5;
        #100;
        bcd = 6;
        #100;
        bcd = 7;
        #100;
        bcd = 8;
        #100;
        bcd = 9;
        #100;
        bcd = 10;
        #100;
        bcd = 15;
        #100;
        $finish;
    end

endmodule