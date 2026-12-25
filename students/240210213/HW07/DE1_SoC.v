module DE1_SoC (
    input  wire        CLOCK_50,
    input  wire [9:0]  SW,
    input  wire [3:0]  KEY_N,
    output wire [9:0]  LEDR,
    output wire [6:0]  HEX0_N,
    output wire [6:0]  HEX1_N,
    output wire [6:0]  HEX2_N,
    output wire [6:0]  HEX3_N,
    output wire [6:0]  HEX4_N,
    output wire [6:0]  HEX5_N
);
  wire clk_1hz, clk_2hz, cout;
wire [9:0] q;
wire a, b, c, d, e, f, g;

clk_gen U_CLK(CLOCK_50, SW[0], clk_1hz, clk_2hz);
cd4017 U_CNT(~KEY_N[0], q[3] | ~SW[0], 1'b0, cout, q);
cd4511 U_DEC(q[1], q[2], 1'b0, 1'b0, a, b, c, d, e, f, g);

assign LEDR = {9'b0, (q[1] & clk_1hz) | (q[2] & clk_2hz)};
assign HEX0_N = ~{g, f, e, d, c, b, a};
assign HEX1_N = 7'b1111111;
assign HEX2_N = 7'b1111111;
assign HEX3_N = 7'b1111111;
assign HEX4_N = 7'b1111111;
assign HEX5_N = 7'b1111111;
endmodule