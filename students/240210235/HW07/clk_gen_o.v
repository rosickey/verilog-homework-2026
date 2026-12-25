module clk_gen_o(clk_500hz, clk_1hz, clk_2hz);
    input clk_500hz;
    output reg clk_1hz = 1'b0;
    output reg clk_2hz = 1'b0;
    	reg [8:0] cnt1 = 9'd0;
    	reg [7:0] cnt2 = 8'd0;
    	always @(posedge clk_500hz) begin
     	if (cnt1 >= 9'd249) begin
            cnt1 <= 9'd0;
            clk_1hz <= ~clk_1hz;
        end
        else
            cnt1 <= cnt1 + 1'b1;
    end
    always @(posedge clk_500hz) begin
        if (cnt2 >= 8'd124) begin
            cnt2 <= 8'd0;
            clk_2hz <= ~clk_2hz;
        end
        else
            cnt2 <= cnt2 + 1'b1;
    end
endmodule