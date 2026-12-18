module clk_gen_o(clk, div, led);
    input clk;
    input [24:0] div;
    output reg led;

    reg [24:0] cnt;
    initial begin
        cnt = 25'd0;
        led = 1'b0;
    end

    always @(posedge clk) begin
        if(cnt == div) begin
            cnt <= 25'd0;
            led <= ~led;
        end
        else begin
            cnt <= cnt + 1'b1;
        end
    end
endmodule