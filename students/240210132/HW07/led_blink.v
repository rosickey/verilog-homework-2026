module led_blink(clk, reset, led1, led2);
        input   clk;
        input   reset;
        output  led1;
        output  led2;
        reg [3:0] cnt;

        always@(posedge clk or posedge reset)
        begin
                if(reset)
                        cnt <= 4'd0;
                else
                        cnt <= cnt + 1'b1;
        end

        assign led1 = cnt[2];
        assign led2 = cnt[3];
endmodule
