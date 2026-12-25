`timescale 1ns/1ps

module DE1_SoC(CLOCK_500Hz, KEY_N, LEDR, HEX0_N);
    input CLOCK_500Hz;
    input [3:0] KEY_N;
    output [9:0] LEDR;
    output [6:0] HEX0_N;

    wire [9:0] q;
    wire a, b, c, d, e, f, g;
    wire press, blink, cout, reset;
    wire [7:0] zq;
    reg [4:0] samples;
    reg held, power_on;

    // Q3 resets the counter: 0 -> 1 -> 2 -> 0.
    assign reset = power_on | q[3];
    assign zq = q[2] ? 8'd50 : 8'd100;

    cd4017 u_count(CLOCK_500Hz, reset, ~press, cout, q);
    cd4511 u_digit(1'b0, 1'b0, q[2], q[1], a, b, c, d, e, f, g);
    clk_gen_o u_clk(blink, 8'd50, zq, CLOCK_500Hz, press);

    assign HEX0_N = ~{g, f, e, d, c, b, a};
    assign LEDR = {9'b0, (q[1] | q[2]) & blink};

    // KEY0 is active low. Count once until a stable release.
    initial
    begin
        samples = 5'b11111;
        held = 1'b0;
        power_on = 1'b1;
    end

    assign press = !held && (samples[4:2] == 3'b000);

    always @(posedge CLOCK_500Hz)
    begin
        power_on <= 1'b0;
        samples <= {samples[3:0], KEY_N[0]};
        case (samples[4:2])
            3'b000: held <= 1'b1;
            3'b111: held <= 1'b0;
            default: held <= held;
        endcase
    end
endmodule
