module clk_gen_o(clk, clk_out);
    parameter HIGH = 250;
    parameter LOW  = 250;

    input clk;
    output clk_out;
    reg clk_out;
    reg [31:0] cnt;

    initial
    begin
        clk_out = 1'b0;
        cnt = 32'd0;
    end

    always @(posedge clk)
    begin
        if(clk_out)
        begin
            if(cnt >= HIGH - 1)
            begin
                cnt <= 32'd0;
                clk_out <= 1'b0;
            end
            else
                cnt <= cnt + 32'd1;
        end
        else
        begin
            if(cnt >= LOW - 1)
            begin
                cnt <= 32'd0;
                clk_out <= 1'b1;
            end
            else
                cnt <= cnt + 32'd1;
        end
    end
endmodule
