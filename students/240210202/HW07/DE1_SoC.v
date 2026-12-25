`timescale 1ns/1ps
module DE1_SoC(CLOCK_500Hz, KEY_N, LEDR, HEX0_N);
    input CLOCK_500Hz;
    input [3:0] KEY_N;
    output [9:0] LEDR;
    output [6:0] HEX0_N;
    wire [9:0] q;
    wire a, b, c, d, e, f, g, blink, cout;
    reg [4:0] samples = 5'b11111;
    reg held = 1'b0, power_on = 1'b1;
    wire press = !held && (samples[4:2] == 3'b000);
    always @(posedge CLOCK_500Hz) begin
        {power_on, samples} <= {1'b0, samples[3:0], KEY_N[0]};
        held <= press || (held && (samples[4:2] != 3'b111));
    end
    cd4017 u_count(CLOCK_500Hz, power_on | q[3], ~press, cout, q);
    cd4511 u_digit(1'b0, 1'b0, q[2], q[1], a, b, c, d, e, f, g);
    clk_gen_o u_clk(blink, 8'd50, q[2] ? 8'd50 : 8'd100, CLOCK_500Hz, press);
    assign {HEX0_N, LEDR} = {~{g, f, e, d, c, b, a}, 9'b0, (q[1] | q[2]) & blink};
endmodule
