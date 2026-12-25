module DE1_SoC (
    input  wire        CLOCK_50,
    input  wire  [9:0] SW,
    input  wire  [3:0] KEY_N,
    output wire  [9:0] LEDR,
    output wire  [6:0] HEX0_N,
    output wire  [6:0] HEX1_N,
    output wire  [6:0] HEX2_N,
    output wire  [6:0] HEX3_N,
    output wire  [6:0] HEX4_N,
    output wire  [6:0] HEX5_N
);
    wire clk;
    clk_gen u_clk(clk);

    reg clk_1hz = 1'b0;
    always @(posedge clk)
        clk_1hz <= ~clk_1hz;

    wire btn_clk;
    assign btn_clk = ~KEY_N[0];

    reg [1:0] por = 2'b00;
    always @(posedge clk)
        if (!por[1])
            por <= por + 1'b1;
    wire por_n;
    assign por_n = ~por[1];

    wire [9:0] q;
    wire cout;
    wire rst;
    assign rst = por_n | q[3];
    cd4017 u_cd4017(btn_clk, rst, 1'b0, cout, q);

    wire A, B;
    assign A = q[1];
    assign B = q[2];

    wire sa, sb, sc, sd, se, sf, sg;
    cd4511 u_cd4511(A, B, 1'b0, 1'b0, sa, sb, sc, sd, se, sf, sg);

    assign HEX0_N = ~{sg, sf, se, sd, sc, sb, sa};
    assign HEX1_N = 7'b1111111;
    assign HEX2_N = 7'b1111111;
    assign HEX3_N = 7'b1111111;
    assign HEX4_N = 7'b1111111;
    assign HEX5_N = 7'b1111111;

    reg led;
    always @(*)
    begin
        if (q[1])
            led = clk_1hz;
        else if (q[2])
            led = clk;
        else
            led = 1'b0;
    end
    assign LEDR = {9'b0, led};
endmodule
