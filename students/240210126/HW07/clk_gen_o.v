module clk_gen_o(clk, rst_n, out_1hz, out_2hz);

    input        clk;
    input        rst_n;
    output       out_1hz;
    output       out_2hz;

    parameter  N1 = 9'd249;   // 1Hz：计 250 拍翻转一次
    parameter  N2 = 8'd124;   // 2Hz：计 125 拍翻转一次

    reg [8:0]  cnt1 = 9'd0;
    reg [7:0]  cnt2 = 8'd0;
    reg        hz1  = 1'b0;
    reg        hz2  = 1'b0;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            cnt1 <= 9'd0;
            hz1  <= 1'b0;
        end else if (cnt1 == N1) begin
            cnt1 <= 9'd0;
            hz1  <= ~hz1;
        end else begin
            cnt1 <= cnt1 + 1'b1;
        end
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            cnt2 <= 8'd0;
            hz2  <= 1'b0;
        end else if (cnt2 == N2) begin
            cnt2 <= 8'd0;
            hz2  <= ~hz2;
        end else begin
            cnt2 <= cnt2 + 1'b1;
        end
    end

    assign out_1hz = hz1;
    assign out_2hz = hz2;

endmodule