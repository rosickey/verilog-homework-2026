module top_tb;
    reg CLOCK_50;
    reg [9:0] SW;
    reg [3:0] KEY_N;
    wire [9:0] LEDR;
    wire [6:0] HEX0_N;
    wire [6:0] HEX1_N;
    wire [6:0] HEX2_N;
    wire [6:0] HEX3_N;
    wire [6:0] HEX4_N;
    wire [6:0] HEX5_N;

    DE1_SoC u_de1_soc(CLOCK_50, SW, KEY_N, LEDR, HEX0_N, HEX1_N, HEX2_N, HEX3_N, HEX4_N, HEX5_N);

    initial
        CLOCK_50 = 1'b0;
    always
        #10 CLOCK_50 = ~CLOCK_50;

    initial
    begin
        $dumpfile("top_tb.vcd");
        $dumpvars(0, top_tb);
        SW = 10'b0000000000;
        KEY_N = 4'b1111;
        #200;
        KEY_N[0] = 1'b0;
        #200;
        KEY_N[0] = 1'b1;
        #200;
        KEY_N[0] = 1'b0;
        #200;
        KEY_N[0] = 1'b1;
        #200;
        KEY_N[0] = 1'b0;
        #200;
        KEY_N[0] = 1'b1;
        #200;
        $finish;
    end
endmodule
