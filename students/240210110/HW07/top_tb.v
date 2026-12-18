module top_tb;
    reg clk;
    wire led_slow;
    wire led_fast;
    
    clk_gen_o u_slow(clk, 25'd9, led_slow);
    clk_gen_o u_fast(clk, 25'd4, led_fast);

    initial begin
        $dumpfile("done");
        $dumpvars();
        clk = 1'b0;
    end

    always #10 clk = ~clk;
    initial begin
        #2000;
        $finish;
    end
endmodule