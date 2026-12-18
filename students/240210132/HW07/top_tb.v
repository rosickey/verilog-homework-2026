// ==========================================================
//  HW07  testbench             240210132  熊金涛
//  观察 led_fast / led_slow 的翻转节拍，仿真跑满 4000ns
// ==========================================================

module top_tb;

        wire led_fast;
        wire led_slow;

        led_blink u_led_blink(led_fast, led_slow);

        initial
        begin
                $dumpfile("hw07_240210132.vcd");
                $dumpvars(0, top_tb);

                $display("HW07 240210132 simulation start");
                $monitor("t=%0t  led_fast=%b  led_slow=%b", $time, led_fast, led_slow);

                #4000 $finish;
        end

endmodule
