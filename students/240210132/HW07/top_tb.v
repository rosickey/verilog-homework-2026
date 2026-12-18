module top_tb;
        reg  clk;
        reg  reset;
        wire led1;
        wire led2;

        led_blink uut(clk, reset, led1, led2);

        initial begin
                $dumpfile("report.vcd");
                $dumpvars();

                clk   = 1'b0;
                reset = 1'b1;

                #25  reset = 1'b0;
                #800 $finish;
        end

        always #10 clk = ~clk;

        initial
                $monitor("time=%0t  reset=%b  cnt=%b  led1=%b  led2=%b", $time, reset, uut.cnt, led1, led2);
endmodule
