module clk_gen_o(clk_in, zkb, zq, clk);

    input clk_in;

    input [7:0] zkb;

    input [31:0] zq;

    output reg clk;

    reg [31:0] cnt;

    wire [63:0] prod;

    wire [31:0] high;

    assign prod = zq * zkb;

    assign high = prod / 100;

    initial
    begin
        clk = 1'b0;
        cnt = 32'd0;
    end

    always @(posedge clk_in)
    begin
        if (cnt >= zq - 1)
            cnt <= 32'd0;
        else
            cnt <= cnt + 32'd1;

        if (cnt < high)
            clk <= 1'b1;
        else
            clk <= 1'b0;
    end

endmodule