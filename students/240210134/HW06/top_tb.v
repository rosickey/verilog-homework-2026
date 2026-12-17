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
    wire [2:0] abc;
    wire [7:0] y;

    ls138 u1 (A, B, C, G1, G2A, G2B, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);

    assign abc = {C, B, A};
    assign y = {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7};

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, top_tb);
        $monitor("%0d  G1=%b G2A=%b G2B=%b  %b", abc, G1, G2A, G2B, y);
        G1 = 1;
        G2A = 0;
        G2B = 0;
        A = 0;
        B = 0;
        C = 0;
        #20;
        {C, B, A} = 3'd1;
        #20;
        {C, B, A} = 3'd2;
        #20;
        {C, B, A} = 3'd3;
        #20;
        {C, B, A} = 3'd4;
        #20;
        {C, B, A} = 3'd5;
        #20;
        {C, B, A} = 3'd6;
        #20;
        {C, B, A} = 3'd7;
        #20;
        G1 = 0;
        #20;
        G1 = 1;
        G2A = 1;
        #20;
        G2A = 0;
        G2B = 1;
        #20;
        G2B = 0;
        #20;
        $finish;
    end

endmodule