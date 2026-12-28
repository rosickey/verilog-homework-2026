// cd4017.v
// 按键同步与边沿检测，模 3 循环：0 -> 1 -> 2 -> 0
module cd4017(btn, clk, rst_n, cnt);

    input        btn;
    input        clk;
    input        rst_n;
    output [1:0] cnt;

    reg [1:0] cnt = 2'd0;
    reg       a   = 1'b0;
    reg       b   = 1'b0;
    reg       c   = 1'b0;
    reg       pre = 1'b0;
    wire      chg;
    wire      up;
    reg [1:0] nxt;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            a <= 1'b0;
            b <= 1'b0;
            c <= 1'b0;
        end else begin
            a <= btn;
            b <= a;
            c <= b;
        end
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            pre <= 1'b0;
        else
            pre <= c;
    end

    assign chg = c ^ pre;
    assign up  = c & chg;

    always @(cnt) begin
        case (cnt)
            2'd0:    nxt = 2'd1;
            2'd1:    nxt = 2'd2;
            2'd2:    nxt = 2'd0;
            default: nxt = 2'd0;
        endcase
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            cnt <= 2'd0;
        else if (up)
            cnt <= nxt;
    end

endmodule
