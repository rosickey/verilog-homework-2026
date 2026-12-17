module tb_74ls138;

    reg E1;
    reg E2_N;
    reg E3_N;
    reg S2;
    reg S1;
    reg S0;

    wire [7:0] Y_N;

    ls138 uut(E1, E2_N, E3_N, S2, S1, S0, Y_N);

    integer i;

    initial begin
        $dumpfile("74ls138.vcd");
        $dumpvars(0, tb_74ls138);

        E1 = 1'b0;
        E2_N = 1'b0;
        E3_N = 1'b0;
        S2 = 1'b0;
        S1 = 1'b0;
        S0 = 1'b0;

        #10;

        E1 = 1'b1;
        E2_N = 1'b0;
        E3_N = 1'b0;

        for (i = 0; i < 8; i = i + 1) begin
            {S2, S1, S0} = i[2:0];
            #10;
            $display("sel = %b, Y_N = %b", {S2, S1, S0}, Y_N);
        end

        E1 = 1'b0;
        #10;

        $finish;
    end

endmodule
