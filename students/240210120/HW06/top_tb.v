module top_tb;
    reg A2, A1, A0;
    reg G1, G2A, G2B;
    wire Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;
    wire [2:0] addr;
    wire [7:0] y;

    t74ls138 u_t74ls138(A2, A1, A0, G1, G2A, G2B, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);

    assign addr = {A2, A1, A0};
    assign y = {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0};

    initial
    begin
        $dumpfile("top_tb.vcd");
        $dumpvars();
        $monitor("G1=%b G2A=%b G2B=%b addr=%0d y=%b", G1, G2A, G2B, addr, y);

        G1 = 1'b1; G2A = 1'b0; G2B = 1'b0;
        {A2,A1,A0} = 3'd0; #20;
        {A2,A1,A0} = 3'd1; #20;
        {A2,A1,A0} = 3'd2; #20;
        {A2,A1,A0} = 3'd3; #20;
        {A2,A1,A0} = 3'd4; #20;
        {A2,A1,A0} = 3'd5; #20;
        {A2,A1,A0} = 3'd6; #20;
        {A2,A1,A0} = 3'd7; #20;

        {A2,A1,A0} = 3'd3;
        G1 = 1'b0; #20;
        G1 = 1'b1; G2A = 1'b1; #20;
        G2A = 1'b0; G2B = 1'b1; #20;

        G2B = 1'b0; {A2,A1,A0} = 3'd5; #20;

        #20 $finish;
    end
endmodule