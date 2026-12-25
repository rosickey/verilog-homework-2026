// clk_gen_o.v
// 500Hz 基准时钟，产生 1Hz、2Hz 两路节拍方波
module clk_gen_o(clk_in, rst_n, p1hz, p2hz);

    input        clk_in;
    input        rst_n;
    output       p1hz;
    output       p2hz;

    localparam  L1 = 9'd249;   // 1Hz 每 250 拍翻转
    localparam  L2 = 8'd124;   // 2Hz 每 125 拍翻转

    reg [8:0] div1 = 9'd0;
    reg [7:0] div2 = 8'd0;
    reg       out1 = 1'b0;
    reg       out2 = 1'b0;

    wire tick1 = (div1 == L1);
    wire tick2 = (div2 == L2);

    always @(posedge clk_in or negedge rst_n) begin
        if (!rst_n)
            div1 <= 9'd0;
        else if (tick1)
            div1 <= 9'd0;
        else
            div1 <= div1 + 1'b1;
    end

    always @(posedge clk_in or negedge rst_n) begin
        if (!rst_n)
            out1 <= 1'b0;
        else if (tick1)
            out1 <= ~out1;
    end

    always @(posedge clk_in or negedge rst_n) begin
        if (!rst_n)
            div2 <= 8'd0;
        else if (tick2)
            div2 <= 8'd0;
        else
            div2 <= div2 + 1'b1;
    end

    always @(posedge clk_in or negedge rst_n) begin
        if (!rst_n)
            out2 <= 1'b0;
        else if (tick2)
            out2 <= ~out2;
    end

    assign p1hz = out1;
    assign p2hz = out2;

endmodule
