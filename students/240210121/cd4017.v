module cd4017(key, sample_clk, rst_n, value);

    input        key;
    input        sample_clk;
    input        rst_n;
    output [1:0] value;

    reg [1:0] value = 2'd0;
    reg       d1    = 1'b0;
    reg       d2    = 1'b0;
    reg       steady = 1'b0;
    reg       prior = 1'b0;
    wire      rise;

    always @(posedge sample_clk or negedge rst_n) begin
        if (!rst_n) begin
            d1     <= 1'b0;
            d2     <= 1'b0;
            steady <= 1'b0;
        end else begin
            d1     <= key;
            d2     <= d1;
            steady <= d2;
        end
    end

    always @(posedge sample_clk or negedge rst_n) begin
        if (!rst_n) begin
            prior <= 1'b0;
        end else begin
            prior <= steady;
        end
    end

    assign rise = steady & (~prior);

    always @(posedge sample_clk or negedge rst_n) begin
        if (!rst_n) begin
            value <= 2'd0;
        end else if (rise) begin
            value <= (value == 2'd2) ? 2'd0 : value + 1'b1;
        end
    end

endmodule