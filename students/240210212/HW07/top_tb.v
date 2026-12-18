`timescale 1ns / 1ns
module tb;
wire clk;
wire led_fast, led_slow;

clk_gen_o u_clk(clk);
led_blink u_led(clk, led_fast, led_slow);

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb);
    #4500;
    $finish;
end
endmodule