`timescale 1ns / 1ps

module DE1_SoC (
    input  wire        CLOCK_50,
    input  wire [3:0]  KEY,
    input  wire [9:0]  SW,
    output wire [9:0]  LEDR,
    output wire [6:0]  HEX0,
    output wire [6:0]  HEX1,
    output wire [6:0]  HEX2,
    output wire [6:0]  HEX3,
    output wire [6:0]  HEX4,
    output wire [6:0]  HEX5
);

    wire clk_1hz;
    wire clk_2hz;

    wire [9:0] gear;
    wire [3:0] bcd;

    wire sa;
    wire sb;
    wire sc;
    wire sd;
    wire se;
    wire sf;
    wire sg;

    reg  [1:0] key_sync;
    reg        key_prev;
    wire       key_pulse;

    reg  [1:0] por_sync = 2'b00;
    wire       por_n;

    always @(posedge CLOCK_50)
    begin
        por_sync <= {por_sync[0], 1'b1};
    end

    assign por_n = por_sync[1];

    always @(posedge CLOCK_50)
    begin
        key_sync <= {key_sync[0], KEY[0]};
        key_prev <= key_sync[1];
    end

    assign key_pulse = key_prev & ~key_sync[1];

    clk_gen u_clk_1hz (clk_1hz, 7'd50, 32'd50000000, CLOCK_50, ~por_n);
    clk_gen u_clk_2hz (clk_2hz, 7'd50, 32'd25000000, CLOCK_50, ~por_n);

    cd4017 u_gear (key_pulse, gear[3] | ~por_n, 1'b0, , gear);

    assign bcd = {2'b00, gear[2], gear[1]};

    cd4511 u_dec (bcd[0], bcd[1], bcd[2], bcd[3], sa, sb, sc, sd, se, sf, sg);

    assign HEX0 = ~{sg, sf, se, sd, sc, sb, sa};
    assign HEX1 = 7'b1111111;
    assign HEX2 = 7'b1111111;
    assign HEX3 = 7'b1111111;
    assign HEX4 = 7'b1111111;
    assign HEX5 = 7'b1111111;

    assign LEDR[0] = (gear[1] & clk_1hz) | (gear[2] & clk_2hz);
    assign LEDR[9:1] = 9'b0;

endmodule
