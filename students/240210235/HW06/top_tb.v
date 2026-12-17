module tb_138;
    reg  [2:0] A;
    reg        G1, G2N, G3N;
    wire [7:0] Y;

    decoder_74l138 uut(
        .A(A), .G1(G1), .G2N(G2N), .G3N(G3N), .Y(Y)
    );

    integer i;
    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_138);

        G1  = 1;
        G2N = 0;
        G3N = 0;

        for (i = 0; i < 8; i = i + 1) begin
            A = i[2:0];
            #10;
        end

        G1 = 0; #10;
        G1 = 1; #10;
        G2N = 1; #10;
        G2N = 0; #10;
        G3N = 1; #10;

        $finish;
    end
endmodule