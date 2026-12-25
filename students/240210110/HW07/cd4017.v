module cd4017(cp, sclk, rst_n, q);

    input        cp;
    input        sclk;
    input        rst_n;
    output [1:0] q;

    reg [1:0] q = 2'd0;
    reg       sync1 = 1'b0;
    reg       sync2 = 1'b0;
    reg [2:0] key_cnt = 3'd0;
    reg       key_stable = 1'b0;
    reg       key_last = 1'b0;
    wire      pedge;

    always @(posedge sclk or negedge rst_n) begin
        if (!rst_n) begin
            sync1 <= 1'b0;
            sync2 <= 1'b0;
        end else begin
            sync1 <= cp;
            sync2 <= sync1;
        end
    end

    always @(posedge sclk or negedge rst_n) begin
        if (!rst_n) begin
            key_cnt    <= 3'd0;
            key_stable <= 1'b0;
        end else if (sync2) begin
            if (key_cnt == 3'd5) begin
                key_stable <= 1'b1;
            end else begin
                key_cnt <= key_cnt + 1'b1;
            end
        end else begin
            key_cnt    <= 3'd0;
            key_stable <= 1'b0;
        end
    end

    always @(posedge sclk or negedge rst_n) begin
        if (!rst_n) begin
            key_last <= 1'b0;
        end else begin
            key_last <= key_stable;
        end
    end

    assign pedge = key_stable & (~key_last);

    
    always @(posedge sclk or negedge rst_n) begin
        if (!rst_n) begin
            q <= 2'd0;
        end else if (pedge) begin
            if (q == 2'd2) begin
                q <= 2'd0;
            end else begin
                q <= q + 1'b1;
            end
        end
    end

endmodule