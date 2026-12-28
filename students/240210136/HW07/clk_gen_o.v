module CLK_GEN_O #(
    parameter [24:0] CNT_1HZ_MAX = 25'd24999999,
    parameter [24:0] CNT_2HZ_MAX = 25'd12499999
)(
    CLK_50M,
    RST_N,
    CLK_1HZ,
    CLK_2HZ
);
input CLK_50M;
input RST_N;
output reg CLK_1HZ;
output reg CLK_2HZ;

reg [24:0] cnt1;
reg [24:0] cnt2;

always @(posedge CLK_50M or negedge RST_N) begin
    if(!RST_N) begin
        cnt1 <= 25'd0;
        CLK_1HZ <= 1'b0;
    end
    else if(cnt1 == CNT_1HZ_MAX) begin
        cnt1 <= 25'd0;
        CLK_1HZ <= ~CLK_1HZ;
    end
    else begin
        cnt1 <= cnt1 + 1'b1;
    end
end

always @(posedge CLK_50M or negedge RST_N) begin
    if(!RST_N) begin
        cnt2 <= 25'd0;
        CLK_2HZ <= 1'b0;
    end
    else if(cnt2 == CNT_2HZ_MAX) begin
        cnt2 <= 25'd0;
        CLK_2HZ <= ~CLK_2HZ;
    end
    else begin
        cnt2 <= cnt2 + 1'b1;
    end
end

endmodule
