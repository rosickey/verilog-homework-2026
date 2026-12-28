`timescale 1ns/1ps

module clk_gen_o(clk, zkb, zq, clk_in, restart);
    input [7:0] zkb, zq;
    input clk_in, restart;
    output clk;
    reg [10:0] ticks;
    wire [10:0] period_ticks, high_ticks;

    // HW04: zkb is duty in percent. One zq unit is 10 ms at 500 Hz.
    assign period_ticks = zq * 5;
    assign high_ticks = period_ticks * zkb / 100;
    assign clk = (ticks < high_ticks);

    initial ticks = 0;

    always @(posedge clk_in)
    begin
        if (restart || ticks + 1'b1 >= period_ticks)
            ticks <= 0;
        else
            ticks <= ticks + 1'b1;
    end
endmodule
