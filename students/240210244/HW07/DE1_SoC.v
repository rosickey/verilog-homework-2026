// The real DE1-SoC top-level interface: these are the board's own pin
// names, not a stand-in for them, so this file can go straight into
// Quartus with only a pin assignment added. Every port here is optional
// for the simulator - a design that only declares SW and LEDR is a
// perfectly normal first lab.
module DE1_SoC(CLOCK_50, KEY_N, LEDR,
                HEX0_N, HEX1_N, HEX2_N,
                HEX3_N, HEX4_N, HEX5_N);
 input CLOCK_50;
 input [3:0] KEY_N;
 output [9:0] LEDR;
 output [6:0] HEX0_N;
 output [6:0] HEX1_N;
 output [6:0] HEX2_N;
 output [6:0] HEX3_N;
 output [6:0] HEX4_N;
 output [6:0] HEX5_N;
 wire clk_1hz;
 wire clk_2hz;
 wire [3:0] state;
 wire a, b, c, d, e, f, g;
 CLK_GEN_O u3(CLOCK_50, clk_1hz, clk_2hz);
 CD4017 u2(CLOCK_50, KEY_N[0], state);
 CD4511 u1(state[3], state[2], state[1], state[0],
           a, b, c, d, e, f, g);
 assign HEX0_N = ~{g, f, e, d, c, b, a};
 assign HEX1_N = 7'b1111111;
 assign HEX2_N = 7'b1111111;
 assign HEX3_N = 7'b1111111;
 assign HEX4_N = 7'b1111111;
 assign HEX5_N = 7'b1111111;
 assign LEDR[0] = (state == 4'd1) ? clk_1hz :
                  (state == 4'd2) ? clk_2hz : 1'b0;
 assign LEDR[9:1] = 9'b0;
 endmodule