module clk_gen_o(clk, rst_n, clk_1hz, clk_2hz);

    input        clk;
    input        rst_n;
    output       clk_1hz;
    output       clk_2hz;

    reg [8:0] cnt1 = 9'd0;
    reg [7:0] cnt2 = 8'd0;
    reg       clk1_r = 1'b0;
    reg       clk2_r = 1'b0;

    
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            cnt1   <= 9'd0;
            clk1_r <= 1'b0;
        end else if (cnt1 == 9'd249) begin
            cnt1   <= 9'd0;
            clk1_r <= ~clk1_r;
        end else begin
            cnt1 <= cnt1 + 1'b1;
        end
    end

    
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            cnt2   <= 8'd0;
            clk2_r <= 1'b0;
        end else if (cnt2 == 8'd124) begin
            cnt2   <= 8'd0;
            clk2_r <= ~clk2_r;
        end else begin
            cnt2 <= cnt2 + 1'b1;
        end
    end

    assign clk_1hz = clk1_r;
    assign clk_2hz = clk2_r;

endmodule