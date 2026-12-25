module cd4017(btn, clk, rst_n, cnt);
    input btn, clk, rst_n; output [1:0] cnt;
    reg [1:0] cnt = 2'd0; reg a = 1'b0, b = 1'b0, c = 1'b0, pre = 1'b0;
    wire chg, up; reg [1:0] nxt;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin a <= 1'b0; b <= 1'b0; c <= 1'b0; end
        else begin a <= btn; b <= a; c <= b; end
    end
    always @(posedge clk or negedge rst_n) pre <= (!rst_n) ? 1'b0 : c;
    assign chg = c ^ pre; assign up = c & chg;
    always @(cnt) case (cnt)
        2'd0: nxt = 2'd1; 2'd1: nxt = 2'd2; 2'd2: nxt = 2'd0; default: nxt = 2'd0;
    endcase
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) cnt <= 2'd0; else if (up) cnt <= nxt;
    end
endmodule